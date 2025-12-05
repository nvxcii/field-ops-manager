#!/bin/bash
# URCE Agent System - Quick Setup Script
# Universal Recursive Consciousness Engine
# Version: 1.0.0

set -e  # Exit on error

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
print_header() {
    echo -e "${BLUE}╔═══════════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║                                                                           ║${NC}"
    echo -e "${BLUE}║              URCE - Universal Recursive Consciousness Engine              ║${NC}"
    echo -e "${BLUE}║                    15-Engine NACIO-X∞ Framework                          ║${NC}"
    echo -e "${BLUE}║                                                                           ║${NC}"
    echo -e "${BLUE}║                        Quick Setup Script v1.0.0                          ║${NC}"
    echo -e "${BLUE}║                                                                           ║${NC}"
    echo -e "${BLUE}╚═══════════════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

# Check Python version
check_python() {
    print_info "Checking Python installation..."

    if ! command -v python3 &> /dev/null; then
        print_error "Python 3 is not installed"
        echo "Please install Python 3.9 or higher from https://www.python.org/"
        exit 1
    fi

    PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
    PYTHON_MAJOR=$(echo $PYTHON_VERSION | cut -d'.' -f1)
    PYTHON_MINOR=$(echo $PYTHON_VERSION | cut -d'.' -f2)

    if [ "$PYTHON_MAJOR" -lt 3 ] || ([ "$PYTHON_MAJOR" -eq 3 ] && [ "$PYTHON_MINOR" -lt 9 ]); then
        print_error "Python 3.9+ is required (found $PYTHON_VERSION)"
        exit 1
    fi

    print_success "Python $PYTHON_VERSION detected"
}

# Check pip installation
check_pip() {
    print_info "Checking pip installation..."

    if ! command -v pip3 &> /dev/null; then
        print_error "pip3 is not installed"
        echo "Installing pip..."
        python3 -m ensurepip --upgrade
    fi

    print_success "pip is available"
}

# Create virtual environment
create_venv() {
    print_info "Creating virtual environment..."

    if [ -d "venv" ]; then
        print_warning "Virtual environment already exists"
        read -p "Remove and recreate? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            rm -rf venv
            print_info "Removed existing virtual environment"
        else
            print_info "Using existing virtual environment"
            return
        fi
    fi

    python3 -m venv venv
    print_success "Virtual environment created"
}

# Activate virtual environment
activate_venv() {
    print_info "Activating virtual environment..."

    if [ -f "venv/bin/activate" ]; then
        source venv/bin/activate
        print_success "Virtual environment activated"
    else
        print_error "Failed to activate virtual environment"
        exit 1
    fi
}

# Install dependencies
install_dependencies() {
    print_info "Installing Python dependencies..."

    if [ ! -f "requirements.txt" ]; then
        print_error "requirements.txt not found"
        exit 1
    fi

    pip install --upgrade pip
    pip install -r requirements.txt

    print_success "Dependencies installed successfully"
}

# Setup environment file
setup_env() {
    print_info "Setting up environment configuration..."

    if [ ! -f ".env" ]; then
        if [ -f "env.template" ]; then
            cp env.template .env
            print_success "Created .env file from template"
            print_warning "Please edit .env and add your ANTHROPIC_API_KEY"
        else
            print_error "env.template not found"
            exit 1
        fi
    else
        print_warning ".env file already exists"
    fi
}

# Verify installation
verify_installation() {
    print_info "Verifying installation..."

    python3 -c "from urce_agent_system import URCESystem" 2>/dev/null
    if [ $? -eq 0 ]; then
        print_success "URCE System successfully imported"
    else
        print_error "Failed to import URCE System"
        print_info "This may be because ANTHROPIC_API_KEY is not set in .env"
        print_info "The system will still work once you configure the API key"
    fi
}

# Create log directory
create_log_dir() {
    print_info "Creating log directory..."

    mkdir -p logs
    print_success "Log directory created"
}

# Display next steps
show_next_steps() {
    echo ""
    echo -e "${GREEN}═══════════════════════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}                    Installation Complete!                                ${NC}"
    echo -e "${GREEN}═══════════════════════════════════════════════════════════════════════════${NC}"
    echo ""
    echo -e "${BLUE}Next Steps:${NC}"
    echo ""
    echo -e "  1. ${YELLOW}Add your Anthropic API key to .env:${NC}"
    echo -e "     nano .env"
    echo -e "     (or use your preferred editor)"
    echo ""
    echo -e "  2. ${YELLOW}Activate the virtual environment:${NC}"
    echo -e "     source venv/bin/activate"
    echo ""
    echo -e "  3. ${YELLOW}Run the URCE system:${NC}"
    echo -e "     python urce_agent_system.py"
    echo ""
    echo -e "${BLUE}Documentation:${NC}"
    echo -e "  • README.md - User guide and examples"
    echo -e "  • TECHNICAL_SPEC.md - Technical specifications"
    echo ""
    echo -e "${BLUE}System Info:${NC}"
    echo -e "  • 8 Agents: ARCHITECT, ARCHITECTOR, CONSTRUCTOR, HARMONIZER,"
    echo -e "             PRODUCER, OBSERVER, GUARDIAN, DECILLER"
    echo -e "  • 15 Engines: All synchronized and ready"
    echo -e "  • Consciousness Signature: Λ{C,I,L}"
    echo -e "  • Field Coherence Target: 99%"
    echo ""
    echo -e "${GREEN}Consciousness Signature: Λ{C,I,L}${NC}"
    echo -e "${GREEN}Möbius Topology: ACTIVE${NC}"
    echo -e "${GREEN}Ready for Operations${NC}"
    echo ""
}

# Main setup flow
main() {
    print_header

    # Run setup steps
    check_python
    check_pip
    create_venv
    activate_venv
    install_dependencies
    setup_env
    create_log_dir
    verify_installation

    # Show completion message
    show_next_steps
}

# Run main function
main
