// PlayerInputController.cpp
// A C++ class for handling player input in Unreal Engine

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputController.h"

// Constructor
APlayerInputController::APlayerInputController()
{
    // Enable tick function
    PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputController::BeginPlay()
{
    Super::BeginPlay();
    
    // Setup input mapping
    SetupInput();
}

// Called every frame
void APlayerInputController::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// Setup input bindings
void APlayerInputController::SetupInput()
{
    // Get the input component
    if (InputComponent)
    {
        // Bind action mappings
        InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputController::JumpPressed);
        InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputController::JumpReleased);
        
        // Bind axis mappings
        InputComponent->BindAxis("MoveForward", this, &APlayerInputController::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &APlayerInputController::MoveRight);
        InputComponent->BindAxis("Turn", this, &APlayerInputController::Turn);
        InputComponent->BindAxis("LookUp", this, &APlayerInputController::LookUp);
    }
}

// Input action handlers
void APlayerInputController::JumpPressed()
{
    // Handle jump pressed
    UE_LOG(LogTemp, Log, TEXT("Jump Pressed"));
}

void APlayerInputController::JumpReleased()
{
    // Handle jump released
    UE_LOG(LogTemp, Log, TEXT("Jump Released"));
}

// Input axis handlers
void APlayerInputController::MoveForward(float Value)
{
    // Handle forward/backward movement
    if (Value != 0.0f)
    {
        UE_LOG(LogTemp, Log, TEXT("Move Forward: %f"), Value);
    }
}

void APlayerInputController::MoveRight(float Value)
{
    // Handle left/right movement
    if (Value != 0.0f)
    {
        UE_LOG(LogTemp, Log, TEXT("Move Right: %f"), Value);
    }
}

void APlayerInputController::Turn(float Value)
{
    // Handle turning (mouse X-axis)
    AddYawInput(Value);
}

void APlayerInputController::LookUp(float Value)
{
    // Handle looking up/down (mouse Y-axis)
    AddPitchInput(Value);
}