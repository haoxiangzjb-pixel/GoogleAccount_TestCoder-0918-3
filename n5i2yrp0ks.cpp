#include "PlayerInputHandler.h"
#include "Engine/World.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);

    // Process movement input
    const FVector MoveVelocity = FVector(CurrentMovementInput.X, CurrentMovementInput.Y, 0.f);
    if (MoveVelocity.SizeSquared() > 0)
    {
        const FRotator MoveRotation = GetControlRotation();
        const FVector MoveDirection = FRotationMatrix(MoveRotation).GetUnitAxis(EAxis::X);
        AddMovementInput(MoveDirection, MoveVelocity.X);
        AddMovementInput(FVector(0.f, 1.f, 0.f), MoveVelocity.Y);
    }
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        // Bind movement events
        InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        
        // Bind look events
        InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
        
        // Bind action events
        InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        CurrentMovementInput.X = Value;
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        CurrentMovementInput.Y = Value;
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    if (Value != 0.0f)
    {
        CurrentLookInput.Y = Value;
    }
}

void APlayerInputHandler::Turn(float Value)
{
    if (Value != 0.0f)
    {
        CurrentLookInput.X = Value;
    }
}

void APlayerInputHandler::Jump()
{
    // Handle jump input
}

void APlayerInputHandler::Fire()
{
    // Handle fire input
}