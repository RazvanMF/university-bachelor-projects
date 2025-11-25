import os
from sympy import isprime, primefactors
from random import randint

class bcolors:
    HEADER = '\033[95m'
    OKBLUE = '\033[94m'
    OKCYAN = '\033[96m'
    OKGREEN = '\033[92m'
    WARNING = '\033[93m'
    FAIL = '\033[91m'
    ENDC = '\033[0m'
    BOLD = '\033[1m'
    UNDERLINE = '\033[4m'

def clear():
    if os.name == 'nt':
        _ = os.system('cls')
    else:
        _ = os.system('clear')


alphabet = [x for x in " abcdefghijklmnopqrstuvwxyz"]

def retrieve_rng_prime(min, max):
    """
helper function
meant to generate a prime between the given boundaries
    """
    prime = randint(min, max)
    while not isprime(prime):  # from synpy, for ease of use 
                                # (but this can be replaced by the Miller-Rabin algorithm for very large numbers, and the usual O(sqrt(n)) algorithm for smaller numbers)
        prime = randint(min, max)
    return prime


def find_generator(prime):
    """
helper function
meant to find a generator for the multiplicative finite group of (1, 2, ..., prime - 1)
    """
    limit = prime - 1
    factors = primefactors(limit)  # from synpy, for ease of use (but this can be replaced with a ~O(sqrt(n)) function that retrieves the factors w/o their powers)
    
    # we'll go through all numbers from 2 to prime, and check the property below. if it isn't achieved, we continue with the next generator.
    for g in range(2, prime):
        is_generator = True
        for q in factors:
            # for all generators, we know that (g^((prime - 1) / q)) % prime CAN'T BE 1
            if pow(g, limit // q, prime) == 1:
                is_generator = False
                break
        if is_generator:
            return g
    
    raise Exception(f"{bcolors.FAIL}[x_x] FATAL ERROR. GENERATOR NOT FOUND BUT EXPECTED")


def key_generator(p = -1):
    """
this is the key generation part of the algorithm. it will generate a public and private key based on a provided (or randomly generated) prime number,
and generator of the multiplicative finite group of Zp

returns a 2-tuple containing a 3-tuple for the public key and an integer for the private key
    """
    MIN = pow(10, 2)
    MAX = pow(10, 9)

    if (p == -1 or not isprime(p)):
        print(f"{bcolors.WARNING}[T_T] PRIME NUMBER WASN'T PROVIDED OR IT WASN'T PRIME.{bcolors.ENDC}")
        print(f"['_'] GENERATING A PRIME NUMBER\n\tWITHIN {MIN} AND {MAX}...")
        p = retrieve_rng_prime(MIN, MAX)
    else:
        print(f"{bcolors.OKGREEN}[^o^] PROVIDED PRIME NUMBER IS VALID.{bcolors.ENDC}")
    
    print(f"['_'] PRIME NUMBER (p) is {p}")

    print(f"\n['_'] RETRIEVING GENERATOR FOR MULTIPLICATIVE FINITE GROUP Z({p})")
    g = find_generator(p)
    print(f"{bcolors.OKGREEN}[^o^] GENERATOR (g) SUCCESSFULLY RETRIEVED.{bcolors.ENDC}")
    print(f"['_'] GENERATOR (g) IS {g}")

    print(f"\n['_'] GENERATING RANDOM INTEGER (a) BETWEEN 1 and {p - 2}...")
    a = randint(1, p - 2)
    print(f"{bcolors.OKGREEN}[^o^] RANDOM NUMBER (a) SUCCESSFULLY GENERATED.{bcolors.ENDC}")
    print(f"['_'] RANDOM NUMBER (a) IS {a}")

    print(f"\n['_'] PREPARING (g^a mod p)...")
    ga = pow(g, a, p)
    print(f"{bcolors.OKGREEN}[^o^] FACTOR (g^a % p) SUCCESSFULLY GENERATED.{bcolors.ENDC}")
    print(f"['_'] FACTOR (g^a % p) IS {ga}")

    print()
    print()
    print(f"['_'] PUBLIC KEY IS ({p}(p), {g}(g), {ga}(ga))")
    print(f"['_'] PRIVATE KEY IS {a}(a)")
    return ((p, g, ga), a)


def encryption(public_key, message):
    """
    this is the encryption part of the algorithm. it takes in the public key and the message we want to encrypt.

    returns a 5-tuple containing alpha, beta as blocks, length of a block in letters in plain and ciphertext and the ciphertext derived from beta
    """
    p, g, ga = public_key
    print(f"['_'] FINDING MAXIMUM BLOCK SIZES FOR PLAINTEXT AND CIPHERTEXT (CONSIDERING MESSAGE SIZE AND BASE 27)...")
    low = 1
    while (pow(27, low) < p):
        low += 1
    high = low
    low -= 1
    print(f"{bcolors.OKGREEN}[^o^] SUCCESSFULLY GENERATED BLOCK SIZES{bcolors.ENDC}")
    print(f"['_'] PLAINTEXT BLOCK SIZE IS {low} AND CIPHERTEXT BLOCK SIZE IS {high} (27^{low} = {pow(27, low)}; 27^{high} = {pow(27, high)}; {pow(27, low)} < {p} < {pow(27, high)})")

    print(f"\n['_'] PREPARING PADDED MESSAGE AND ENCODED MESSAGE...")
    padded_message = message
    while len(padded_message) % low != 0:
        padded_message += " "
    encoded_message = []
    for i in range(0, len(padded_message), low):
        index = low - 1
        result = 0
        for j in range(0, low):
            print(f"\ti is {i}, j is {j}, char in message is {padded_message[i + j]}, ord is {max(ord(padded_message[i + j]) - ord('a'), 0)}, pow is {pow(27, index)}, result is {max(ord(padded_message[i + j]) - ord('a') + 1, 0) * pow(27, index)}")
            result += max(0, (ord(padded_message[i + j]) - ord('a') + 1)) * pow(27, index)
            index -= 1
        print()
        encoded_message.append(result)
    print(f"{bcolors.OKGREEN}[^o^] SUCCESSFULLY ENCODED MESSAGE \"{message}\"\n\tINTO {encoded_message}{bcolors.ENDC}")

    print(f"\n['_'] GENERATING RANDOM NUMBER FOR ALPHA AND BETA CALCULATION...")
    k = randint(1, p - 1)
    print(f"{bcolors.OKGREEN}[^o^] SUCCESSFULLY GENERATED RANDOM NUMBER (k) FOR ALPHA AND BETA CALCULATION.{bcolors.ENDC}")
    print(f"['_'] RANDOM NUMBER (k) IS {k}")

    print(f"\n['_'] COMPUTING ALPHA AND BETA (AS BLOCKS)...")
    alpha = pow(g, k, p)
    beta_encrypted_blocks = []
    for block in encoded_message:
        beta_encrypted_blocks.append(((block % p) * pow(ga, k, p)) % p)
    print(f"{bcolors.OKGREEN}[^o^] ALPHA AND BETA (AS BLOCKS) SUCCESSFULLY COMPUTED.{bcolors.ENDC}")
    print(f"['_'] ALPHA IS {alpha} AND BETA (AS BLOCKS) IS\n\t{beta_encrypted_blocks}")

    print(f"\n['_'] PREPARING TO COMPUTE BETA AS CIPHERTEXT...")
    ciphertext = ""
    for block in beta_encrypted_blocks:
        index = high - 1
        mutable_block = block
        print(f"\tfor block {block}: ", end="")
        while index >= 0:
            position = mutable_block // pow(27, index)
            ciphertext += alphabet[position]
            mutable_block -= position * pow(27, index)
            if (index > 0):
                print(f"{position * pow(27, index)} + ", end="")
            else:
                print(f"{position * pow(27, index)}")
            index -= 1
    print(f"{bcolors.OKGREEN}[^o^] SUCCESSFULLY COMPUTED BETA AS CIPHERTEXT.{bcolors.ENDC}")
    print(f"['_'] BETA AS CIPHERTEXT IS \"{ciphertext}\"")

    return (alpha, beta_encrypted_blocks, low, high, ciphertext)


def decryption(cipherpair, public_key, private_key):
    alpha, beta, k, l, ciphertext = cipherpair
    p, g, ga = public_key
    a = private_key

    print(f"['_'] PREPARING TO DECODE FROM THE GIVEN CIPHERTEXT (AS SANITY CHECK)")
    while len(ciphertext) % l != 0:
        ciphertext += " "

    encoded_ciphertext = []
    for i in range(0, len(ciphertext), l):
        index = l - 1
        result = 0
        for j in range(0, l):
            print(f"\ti is {i}, j is {j}, char in message is {ciphertext[i + j]}, ord is {max(ord(ciphertext[i + j]) - ord('a'), 0)}, pow is {pow(27, index)}, result is {max(ord(ciphertext[i + j]) - ord('a') + 1, 0) * pow(27, index)}")
            result += max(0, (ord(ciphertext[i + j]) - ord('a') + 1)) * pow(27, index)
            index -= 1
        print()
        encoded_ciphertext.append(result)
    print(f"{bcolors.OKGREEN}[^o^] SUCCESSFULLY ENCODED CIPHERTEXT \"{ciphertext}\"\n\tINTO {encoded_ciphertext}{bcolors.ENDC}")

    if (beta != encoded_ciphertext):
        raise Exception(f"[x_x] FAILED SANITY CHECK")

    print(f"\n['_'] PREPARING TO DECRYPT THE GIVEN CIPHERTEXT BLOCKS VIA THE DECRYPTION FORMULA AND THE PRIVATE KEY...")
    encoded_message = []
    for block in encoded_ciphertext:
        encoded_message.append((pow(alpha, -a, p) * block % p) % p)
    print(f"{bcolors.OKGREEN}[^o^] SUCCESSFULLY DECRYPTED BLOCKS.{bcolors.ENDC}")
    print(f"['_'] RESULT IS: {encoded_message}")

    print(f"\n['_'] PREPARING TO DECODE THE DECRYPTED BLOCKS...")
    plaintext = ""
    for block in encoded_message:
        index = k - 1
        mutable_block = block
        print(f"\tfor block {block}: ", end="")
        while index >= 0:
            position = mutable_block // pow(27, index)
            plaintext += alphabet[position]
            mutable_block -= position * pow(27, index)
            if (index > 0):
                print(f"{position * pow(27, index)} + ", end="")
            else:
                print(f"{position * pow(27, index)}")
            index -= 1
    print(f"{bcolors.OKGREEN}[^o^] SUCCESSFULLY COMPUTED THE DECRYPTED BLOCKS AS PLAINTEXT.{bcolors.ENDC}")
    print(f"['_'] DECRYPTED BLOCKS AS PLAINTEXT IS \"{plaintext}\"")

    return plaintext
    

def key_generator_silent(p = -1):
    MIN = pow(10, 3)
    MAX = pow(10, 5)

    if (p == -1 or not isprime(p)):
        p = retrieve_rng_prime(MIN, MAX)
    g = find_generator(p)
    a = randint(1, p - 2)
    ga = pow(g, a, p)

    return ((p, g, ga), a)


def encryption_silent(public_key, message):
    p, g, ga = public_key

    low = 1
    while (pow(27, low) < p):
        low += 1
    high = low
    low -= 1

    padded_message = message
    while len(padded_message) % low != 0:
        padded_message += " "
    encoded_message = []
    for i in range(0, len(padded_message), low):
        index = low - 1
        result = 0
        for j in range(0, low):
            result += max(0, (ord(padded_message[i + j]) - ord('a') + 1)) * pow(27, index)
            index -= 1
        encoded_message.append(result)

    k = randint(1, p - 1)

    alpha = pow(g, k, p)
    beta_encrypted_blocks = []
    for block in encoded_message:
        beta_encrypted_blocks.append(((block % p) * pow(ga, k, p)) % p)

    ciphertext = ""
    for block in beta_encrypted_blocks:
        index = high - 1
        mutable_block = block
        while index >= 0:
            position = mutable_block // pow(27, index)
            ciphertext += alphabet[position]
            mutable_block -= position * pow(27, index)
            index -= 1

    return (alpha, beta_encrypted_blocks, low, high, ciphertext)


def decryption_silent(cipherpair, public_key, private_key):
    alpha, beta, k, l, ciphertext = cipherpair
    p, g, ga = public_key
    a = private_key

    while len(ciphertext) % l != 0:
        ciphertext += " "

    encoded_ciphertext = []
    for i in range(0, len(ciphertext), l):
        index = l - 1
        result = 0
        for j in range(0, l):
            result += max(0, (ord(ciphertext[i + j]) - ord('a') + 1)) * pow(27, index)
            index -= 1
        encoded_ciphertext.append(result)

    if (beta != encoded_ciphertext):
        raise Exception(f"[x_x] FAILED SANITY CHECK")

    encoded_message = []
    for block in encoded_ciphertext:
        encoded_message.append((pow(alpha, -a, p) * block % p) % p)

    plaintext = ""
    for block in encoded_message:
        index = k - 1
        mutable_block = block
        while index >= 0:
            position = mutable_block // pow(27, index)
            plaintext += alphabet[position]
            mutable_block -= position * pow(27, index)

            index -= 1

    return plaintext


if __name__ == '__main__':
    message = "i am an insecure message that begs to be leaked"
    silent = False

    clear()
    print("~~~~~~~~~~ ELGAMAL ENCRYPTION PROGRAM ~~~~~~~~~~\n")

    print("----- KEY GENERATION BEGIN -----\n")
    public_key, private_key = key_generator() if silent == False else key_generator_silent()
    print("\n----- KEY GENERATION END -----\n")

    print("----- ENCRYPTION BEGIN -----\n")
    cipherpair = encryption(public_key, message) if silent == False else encryption_silent(public_key, message)
    print("\n----- ENCRYPTION END -----\n")

    print("----- DECRYPTION BEGIN -----\n")
    decrypted_message = decryption(cipherpair, public_key, private_key) if silent == False else decryption_silent(cipherpair, public_key, private_key)
    print("\n----- DECRYPTION END -----\n")

    print("----- SANITY CHECK BEGIN -----\n")
    print(f"['_'] ORIGINAL MESSAGE IS \"{message}\".")
    alpha, beta, low, high, ciphertext = cipherpair
    print(f"['_'] ENCRYPTED MESSAGE IS \"{ciphertext}\".")
    print(f"['_'] DECRYPTED MESSAGE IS \"{decrypted_message}\".")
    decrypted_message = decrypted_message.strip()
    print(f"\n['_'] STRIPPED THE DECRYPTED MESSAGE OF EXTRA SPACES.")
    if (message == decrypted_message):
        print(f"{bcolors.OKGREEN}\n[^o^] THE ENCRYPTION ALGORITHM IS VALID. THE MESSAGES ARE THE SAME AFTER STRIPPING.{bcolors.ENDC}")
    else:
        print(f"{bcolors.FAIL}\n[x_x] THE ENCRYPTION ALGORITHM FAILED. THE MESSAGES ARE THE DIFFERENT AFTER STRIPPING.{bcolors.ENDC}")
    print()
    print(message)
    print(decrypted_message)
    print("\n----- SANITY CHECK END -----\n")

