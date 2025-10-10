#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "MyPlayerInputHandler.generated.h"

UCLASS()
class MYGAME_API AMyPlayerInputHandler : public APlayerController
{
	GENERATED_BODY()

public:
	AMyPlayerInputHandler();

	// Example input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);

	void SetupInputComponent() override;

private:
	// Input mapping context and action definitions would typically go here
};