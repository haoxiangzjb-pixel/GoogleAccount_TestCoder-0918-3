// PlayerInputHandler.cpp
// A class to handle player input in Unreal Engine

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Pawn.h"
#include "PlayerInputHandler.h"

// Constructor
APlayerInputHandler::APlayerInputHandler()
{
    // Set this actor to call Tick() every frame. You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    // Setup input bindings
    SetupInputBindings();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// Setup input bindings
void APlayerInputHandler::SetupInputBindings()
{
    // Get the player controller
    APlayerController* PlayerController = GetWorld()->GetFirstPlayerController();
    if (PlayerController)
    {
        // Bind input actions
        PlayerController->InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        PlayerController->InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        PlayerController->InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
        PlayerController->InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        
        PlayerController->InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        PlayerController->InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler::StopJumping);
    }
}

// Movement functions
void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        // Get the pawn controlled by the player
        APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
        if (ControlledPawn)
        {
            // Move the pawn forward based on its rotation
            FVector Direction = FRotationMatrix(ControlledPawn->GetActorRotation()).GetUnitAxis(EAxis::X);
            ControlledPawn->AddMovementInput(Direction, Value);
        }
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        // Get the pawn controlled by the player
        APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
        if (ControlledPawn)
        {
            // Move the pawn right based on its rotation
            FVector Direction = FRotationMatrix(ControlledPawn->GetActorRotation()).GetUnitAxis(EAxis::Y);
            ControlledPawn->AddMovementInput(Direction, Value);
        }
    }
}

// Camera functions
void APlayerInputHandler::Turn(float Rate)
{
    // Turn the pawn based on the rate
    APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
    if (ControlledPawn)
    {
        ControlledPawn->AddControllerYawInput(Rate);
    }
}

void APlayerInputHandler::LookUp(float Rate)
{
    // Look up/down based on the rate
    APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
    if (ControlledPawn)
    {
        ControlledPawn->AddControllerPitchInput(Rate);
    }
}

// Jump functions
void APlayerInputHandler::Jump()
{
    APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
    if (ControlledPawn)
    {
        ControlledPawn->Jump();
    }
}

void APlayerInputHandler::StopJumping()
{
    APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
    if (ControlledPawn)
    {
        ControlledPawn->StopJumping();
    }
}