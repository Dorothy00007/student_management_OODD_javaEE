
public class Student {
	
	    private String email;
	    private String name;
	    private int age;

	    // Constructors
	    public Student() {}
	    public Student(String email, String name, int age) {
	        this.email = email;
	        this.name = name;
	        this.age = age;
	    }

	    // Getters and Setters
	    public String getEmail() { return email; }
	    public void setEmail(String email) { this.email = email; }

	    public String getName() { return name; }
	    public void setName(String name) { this.name = name; }

	    public int getAge() { return age; }
	    public void setAge(int age) { this.age = age; }
	
}
