package builderpattern;

// Product class
public class Computer {
    private String CPU;
    private String RAM;
    private String storage;

    public void setCPU(String CPU) {
        this.CPU = CPU;
    }
    public void setRAM(String RAM) {
        this.RAM = RAM;
    }
    public void setStorage(String storage) {
        this.storage = storage  ;
    }

    @Override
    public String toString() {
        return "Product [partA=" + partA + ", partB=" + partB + ", partC=" + partC + "]";
    }
    
}
