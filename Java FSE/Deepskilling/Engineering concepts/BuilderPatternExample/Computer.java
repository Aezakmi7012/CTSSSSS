package BuilderPatternExample;


public class Computer {
    private String CPU;
    private String RAM;

    private Computer(Builder builder) {
        this.CPU = builder.CPU;
        this.RAM = builder.RAM;
    }

    public String getCPU() { return CPU; }
    public String getRAM() { return RAM; }

    @Override
    public String toString() {
        return "Computer [CPU=" + CPU + ", RAM=" + RAM + "]";
    }

    public static class Builder {
        private String CPU;
        private String RAM;

        public Builder(String CPU, String RAM) {
            this.CPU = CPU;
            this.RAM = RAM;
        }

        public Computer build() {
            return new Computer(this);
        }
    }
}
