package ro.ssvv_v1;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import ro.ssvv_v1.domain.Nota;
import ro.ssvv_v1.domain.Student;
import ro.ssvv_v1.domain.Tema;
import ro.ssvv_v1.repository.NotaXMLRepository;
import ro.ssvv_v1.repository.StudentXMLRepository;
import ro.ssvv_v1.repository.TemaXMLRepository;
import ro.ssvv_v1.service.Service;
import ro.ssvv_v1.validation.NotaValidator;
import ro.ssvv_v1.validation.StudentValidator;
import ro.ssvv_v1.validation.TemaValidator;
import ro.ssvv_v1.validation.Validator;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

@Tag("ExamplePack")
class ExampleTest {

    @Test
    void exampleTestCase() {
        System.out.println("Running an example test...");
        assertTrue(true, "Example assertion passed");
    }

    @Test
    void testAddStudentFunctionalityInvalid() {
        System.out.println("Running the ADD STUDENT functionality...");
        Validator<Student> studentValidator = new StudentValidator();
        Validator<Tema> temaValidator = new TemaValidator();
        Validator<Nota> notaValidator = new NotaValidator();

        StudentXMLRepository fileRepository1 = new StudentXMLRepository(studentValidator, "studenti.xml");
        TemaXMLRepository fileRepository2 = new TemaXMLRepository(temaValidator, "teme.xml");
        NotaXMLRepository fileRepository3 = new NotaXMLRepository(notaValidator, "note.xml");

        Service service = new Service(fileRepository1, fileRepository2, fileRepository3);

        int expectedTC1 = 0, expectedTC2 = 0, actualTC1 = -1, actualTC2 = -1;
        actualTC1 = service.saveStudent("id", "nume", 110);
        actualTC2 = service.saveStudent("id", "nume", 950);

        assertEquals(expectedTC1, actualTC1, "The student was not added to the list");
        assertEquals(expectedTC2, actualTC2, "The student was not added to the list");
    }

    @Test
    void testAddStudentFunctionalityValid() {
        System.out.println("Running the ADD STUDENT functionality...");
        Validator<Student> studentValidator = new StudentValidator();
        Validator<Tema> temaValidator = new TemaValidator();
        Validator<Nota> notaValidator = new NotaValidator();

        StudentXMLRepository fileRepository1 = new StudentXMLRepository(studentValidator, "studenti.xml");
        TemaXMLRepository fileRepository2 = new TemaXMLRepository(temaValidator, "teme.xml");
        NotaXMLRepository fileRepository3 = new NotaXMLRepository(notaValidator, "note.xml");

        Service service = new Service(fileRepository1, fileRepository2, fileRepository3);

        int expectedTC3 = 1, actualTC3 = -1;
        actualTC3 = service.saveStudent("id", "nume", 350);

        assertEquals(expectedTC3, actualTC3, "The student was added to the list");
    }
}
