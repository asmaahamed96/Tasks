import Task1.Manger_Table1;
import Task1.Manger_Table2;
import Task1.Player;
import Task2_Task5.Doctor;
import Task2_Task5.Patient;
import Task3_Task6.Language;
import Task3_Task6.Teacher;
import Task4_Task7.Employee;
import Task4_Task7.Phone;

import java.util.Arrays;

public class Main {
    public static void main(String[] args) {
        Player player=new Player(1L,"Ahmed",25L);
        System.out.println(player);


        Manger_Table1 mangerTable1=new Manger_Table1(1L,"Ahmed",5000L);
        System.out.println(mangerTable1);


        Manger_Table2 mangerTable2=new Manger_Table2(1L,"Ali",25L);
        System.out.println(mangerTable2);


        System.out.println("--------------------------------------------------------------------------------------------------");

        Employee employee=new Employee(1L,"Ahmed",25L);

        Phone phone=new Phone(1L,"0111111111111");

        System.out.println(employee);
        System.out.println(phone);

        System.out.println("------------------------------------------");

        employee.setPhone(phone);
        phone.setEmployee(employee);

        System.out.println(employee.getPhone());
        System.out.println(phone.getEmployee());


        System.out.println("--------------------------------------------------------------------------------------------------");
        Teacher teacher1 = new Teacher(1L,"Ahmed",5000L);
        Teacher teacher2 = new Teacher(2L,"Mohamed",1000L);
        Teacher teacher3 = new Teacher(3L,"Ali",6000L);

        Language language = new Language(1L,"Java");

        System.out.println(teacher1);
        System.out.println(teacher2);
        System.out.println(teacher3);
        System.out.println(language);

        System.out.println("--------------------------------------------");
        language.setTeachers(Arrays.asList(teacher1,teacher2,teacher3));
        teacher1.setLanguage(language);
        teacher2.setLanguage(language);
        teacher3.setLanguage(language);

        System.out.println(language.getTeachers());
        System.out.println(teacher1.getLanguage());
        System.out.println(teacher2.getLanguage());
        System.out.println(teacher3.getLanguage());


        System.out.println("-------------------------------------------------------------------------------------------------");


        Doctor doctor1 = new Doctor(1L,"Ahmed",5000L);
        Doctor doctor2 = new Doctor(2L,"Mohamed",6000L);
        Doctor doctor3 = new Doctor(3L,"Ali",7000L);

        Patient patient1 = new Patient(1L,"Mona",25L);
        Patient patient2 = new Patient(2L,"Sara",30L);
        Patient patient3 = new Patient(3L,"Hassan",35L);

        System.out.println(doctor1);
        System.out.println(doctor2);
        System.out.println(doctor3);
        System.out.println(patient1);
        System.out.println(patient2);
        System.out.println(patient3);
        System.out.println("-------------------------------------------------------");

        doctor1.setPatients(Arrays.asList(patient1,patient2,patient3));
        doctor2.setPatients(Arrays.asList(patient1,patient2));
        doctor3.setPatients(Arrays.asList(patient1,patient3));

        patient1.setDoctors(Arrays.asList(doctor1,doctor2,doctor3));
        patient2.setDoctors(Arrays.asList(doctor1,doctor2));
        patient3.setDoctors(Arrays.asList(doctor1,doctor3));



        System.out.println("Patients");
        System.out.println(doctor1.getPatients());
        System.out.println(doctor2.getPatients());
        System.out.println(doctor3.getPatients());
        System.out.println("Doctors");
        System.out.println(patient1.getDoctors());
        System.out.println(patient2.getDoctors());
        System.out.println(patient3.getDoctors());

    }
}