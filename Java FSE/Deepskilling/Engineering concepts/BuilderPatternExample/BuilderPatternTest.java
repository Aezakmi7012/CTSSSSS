package BuilderPatternExample;

public class BuilderPatternTest {
    public static void main(String[] args) {
        // Basic configuration
        Computer basicComputer = new Computer.Builder("Intel i5", "8GB")
                .storage("256GB SSD")
                .build();
        System.out.println("Basic Computer: " + basicComputer);

        // Gaming configuration
        Computer gamingComputer = new Computer.Builder("Intel i9", "32GB")
                .storage("1TB SSD")
                .graphicsCard("NVIDIA RTX 4090")
                .operatingSystem("Windows 11 Pro")
                .build();
        System.out.println("Gaming Computer: " + gamingComputer);

        // Workstation configuration
        Computer workstation = new Computer.Builder("AMD Ryzen 9", "64GB")
                .storage("2TB NVMe SSD")
                .graphicsCard("AMD Radeon Pro")
                .operatingSystem("Linux Ubuntu 24.04")
                .build();
        System.out.println("Workstation: " + workstation);
    }
}
