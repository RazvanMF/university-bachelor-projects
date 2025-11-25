import math
import sys

import numpy
import torch


def spinner(probability_distribution: list):
    """
        "probability_distribution" contains the probability of an event "i" to occur, and the sum of said probability
    should never cross 1 (in other words, the PDF).

        we could calculate the CDF of this PDF, generate the random variable, and go through each element of the
    CDF and compare the generated number to it.

    e.g. a PDF is [0.3, 0.5, 0.05, 0.15]
         a CDF is [0.3, 0.8, 0.85, 1], we're in case 0 if our random variable is between 0 and 0.29 roughly,
    case 1 between 0.3 and 0.79 roughly, case 2 between 0.8 and 0.84 roughly, case 3 between 0.85 and 0.99 roughly,
    since we'll never have a random variable equal to 1
    """

    cumulative_distribution = numpy.cumsum(probability_distribution)
    if (cumulative_distribution[-1] > 1):
        print("[!] CUMULATIVE SUM EXCEEDS 1", file=sys.stderr)
        return None

    random_number = numpy.random.uniform(0, 1)
    for i in range(0, len(cumulative_distribution)):
        if random_number < cumulative_distribution[i]:
            return i

    print("[!] INTERVAL FOR RANDOM VARIABLE NOT FOUND", file=sys.stderr)
    return None  # if you reached this part, something terrible happened

    # alternatively, we could've just used
    # numpy.random.choice([0, ..., len(probability_distribution)], p=probability_distribution)


def roulette(angle_distribution: list):
    """
    this is essentially the same problem as the spinner one, but we're working with angles this time, and we'll play
        along with it.

    Instead of just dividing everything with 360, we will have an array containing every natural number between
        0 and 359, then randomly pick one. We'll also sum each element of the "angle_distribution" cumulatively and
        do the same operations we did in the "spinner" function
    """

    cumulative_distribution = numpy.cumsum(angle_distribution)
    if (cumulative_distribution[-1] > 360):
        print("[!] CUMULATIVE SUM EXCEEDS 360", file=sys.stderr)
        return None

    angle_pool = numpy.arange(0, 360, 1)
    random_number = numpy.random.choice(angle_pool)
    for i in range(0, len(cumulative_distribution)):
        if random_number < cumulative_distribution[i]:
            return i

    print("[!] INTERVAL FOR RANDOM VARIABLE NOT FOUND", file=sys.stderr)
    return None  # if you reached this part, something terrible happened


def spinner_test(probability_distribution, probability_number_tests):
    results_probability = dict()

    for _ in range(probability_number_tests):
        index = spinner(probability_distribution)
        if index is None:
            raise Exception("Something terrible happened")

        if index in results_probability.keys():
            results_probability[index] += 1
        else:
            results_probability[index] = 1

    print("Performed tests: ", probability_number_tests)
    print("Probability distribution: ", probability_distribution)
    idealized_probability_results = [round(x * probability_number_tests) for x in probability_distribution]
    print("Roughly idealized results: ",
          dict(zip(range(len(idealized_probability_results)), idealized_probability_results)))
    print("Obtained results: ", sorted(results_probability.items()))


def roulette_test(angle_distribution, angle_number_tests):
    results_angle = dict()

    for _ in range(angle_number_tests):
        index = roulette(angle_distribution)
        if index is None:
            raise Exception("Something terrible happened")

        if index in results_angle.keys():
            results_angle[index] += 1
        else:
            results_angle[index] = 1

    print("Performed tests: ", angle_number_tests)
    print("Angle distribution: ", angle_distribution)
    idealized_angle_results = [round(x / 360 * angle_number_tests) for x in angle_distribution]
    print("Roughly idealized results: ", dict(zip(range(len(idealized_angle_results)), idealized_angle_results)))
    print("Obtained results: ", sorted(results_angle.items()))


def monte_carlo_redone(edge_surface, radius_hole):
    """
    this is a "geometric" approach, akin to approximating pi via Monte Carlo
        the idea is to get a random coordinate on the surface and check if it's inside the circle.
        if it is, return true, else return false
    """
    boundsX = [-(edge_surface/2), edge_surface/2]
    boundsY = [-(edge_surface/2), edge_surface/2]

    randomX = numpy.random.choice(numpy.arange(boundsX[0], boundsX[1], 0.1))
    randomY = numpy.random.choice(numpy.arange(boundsY[0], boundsY[1], 0.1))

    return randomX ** 2 + randomY ** 2 <= radius_hole ** 2


def ball_fall_true_monte_carlo_test(edge_surface, radius_hole, falls_number_tests):
    results_falls = {"success": 0, "failure": 0}

    for _ in range(falls_number_tests):
        result = monte_carlo_redone(edge_surface, radius_hole)
        if result:
            results_falls["success"] += 1
        else:
            results_falls["failure"] += 1

    print("Performed tests: ", falls_number_tests)
    print("Obtained results: ", sorted(results_falls.items()))
    print("Obtained success probability: ", dict(sorted(results_falls.items())).get("success") / falls_number_tests)
    print("Expected success probability: ", ((radius_hole ** 2) * numpy.pi) / (edge_surface ** 2))


if __name__ == '__main__':
    # ignore this, this is just to check if my hour-long struggle w/ cuda was worth it
    if torch.cuda.is_available():
        print("GPU available! Winner.")
    else:
        print("Loser.")

    roulette_test([60, 60, 60, 60, 60, 60], 10000)
    print()

    spinner_test([0.3, 0.5, 0.01, 0.19], 500000)
    print()

    ball_fall_true_monte_carlo_test(100, 30, 1000000)
    print()
