Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580096;
	b=qb7stNFbizIS+ARGrAgf9WTQSKb97kHpeRlHD5nUQDSBoVtiUr3CIiQVn7jhHmQOPjAN
	 LlfacnomeNCSpEh5qhqsxN8SD0cCLnLrNrJqcIsVe+W+Trj5el/6LFuOjhhha8T9HBcO4
	 D8yO08BAa26SvLuPAjvAkzKCm8q0DBIJk7hfAyouunOHTLAZe0x0rmIYHCR+h0vzEGUVr
	 FZshzzul09EnsWgLKtSdpppxY5UZK1jzZr/vJsK28I2/h8vK+APCtOzCo+157ta9gRXbB
	 mlZbJRK7kJ0rD9kKSheUVHYHmkZS1p+sklcFPc6Ff5cC1yqbayRhsgFBlepFuxVX5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-ID:X-Developer-Signature:
	 X-Developer-Key;
	bh=DtjKNRn+CU7GCHRcPIvF7QH+dthpeWgJyMJ8Pu6gSuA=;
	b=vhfXr8NlNFT4UFAZrFw817oybMEb9LWhehQRPoPyGFS7vP2g7mDNvx/4IWgJA6A4/+hu
	 QVBmj3740pusWV1QTtIUoMc/JvEGrMqxLOjaAf+Gk6IaMin+kvx3Wbep8gM5w5xgJkdTj
	 tPWLS/BL4hKymIKsaCuxnubr+AQhXjZLp2IKmrrS4y6ChLATAS1HuLM9TIOz4GLCfu6C6
	 xIm5GVR5paPyBQ6vQFeu4Ko7F6+I4afxcRdSVzER2AYOIJ+lHTlv1qlstAk9gCemExp0w
	 g0NtulDWGqdaX4nEgE0Si85FIwSP/1+pk1EgeyrWFZMtnf8mTWetaDzBxOp6YQE1Feg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWNocIid;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EBA606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 18:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWNocIid
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14f644f55so76315a12.3
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 10:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580095; x=1797184895; darn=vger.kernel.org;
        h=message-id:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DtjKNRn+CU7GCHRcPIvF7QH+dthpeWgJyMJ8Pu6gSuA=;
        b=aWNocIidjZZXwQVUQOBqsbqGA4ftquFpePY7M2qArhopVi9/hpJM0cIoMS6xkvri8E
         /pGe46urEZ2RQnsMvLSdX4amKE9LAraDcfZLXXHdHPXFLkXKGy406l2OKIV1OjNPiCsr
         8HF3Y7JyUeP2fdtruhqMdlO4s90VIGphdNvmc8EnqOoUFmtNd7vA1olguClyJnoAUY0O
         LyBYm66JkoJs2VFcRV2eg7qvR8HDgQBsQrz/3As0VWe3KhJci4UGIYcP8pp0684lZEI1
         hTObEdfkonbKUuilJ/QuHkES97VjMM7aQQcokRoSEQYoUfBaA6OY2w7q8Ry5oRKg9eCz
         jA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580095; x=1797184895;
        h=message-id:cc:to:subject:date:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DtjKNRn+CU7GCHRcPIvF7QH+dthpeWgJyMJ8Pu6gSuA=;
        b=VSKR61VpZAqIccj6U/z7cazK4d95efK/LjhEMGD2fq6Yf0yalYuq82vjNd0zwpgz67
         XSi1zUMcrCXOTTyLkplc4Mn9W2k46IhV2qV4MRaIN0Af6PRmFLjESr2LlMgn91bRkC7d
         g8WU3l4a1Pn7iEst9XiDEGzZM81rZ7nHTMc7ueIhmokHVDIQ5JxORU7Yv9JS3AS8s16m
         1GedBwT4A/uwx4u4oJ5Fv7AR8wLIcP/GN19ZBEOtPTqPmalPgHxI3I81vImZLBU08R80
         ZsAu8Vq7H6+yLfWYoAMuPRFWfz7Ax1/GhCAX5yBFU8mf9YXHQlfwoSroDs41AnJBklxX
         o2nQ==
X-Forwarded-Encrypted: i=1; AL+hErFn/hcV37BWO79ZwN8EomH0tCF9RoJA6bQ4qM4AxIu3P6aSV5rLgOmfZlZuOWbGY7oc2KyvVCNCgIHNGA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ubV8LgDvpT1VR/1FfLI+6u3EA1A9m7w28K7OyU4MeHiOub3ZL
	F91H4gWXwc7R/maW/p3djSUtWag0cF2D80JfT0gf5JPGk98RRsexKvgo
X-Gm-Gg: AZFdTZfoIscfiljXg46ASeqQReFRHo+/9IiI6KPyg/gq1wP1bYzyq2Mj8cLudbo73lm
	JCuvBX6mvtOTwvU97jsmi9RQC0Gr8XFXuvGD02oOs2IcSouhr3feAAxmyQJPI92DqFmWhYaaar3
	LCcN+vlhRODd4d/cv2gcc5k8yhBRkZT6IKuzb4MJ98LhwLkCvr4+z3RnwlcCnLP45dxTP2UtvNq
	FtoMvkvHPgF7bFuTcztAE6Rvj539qwXnDwUWZoMy/aPW9wmjmZO7f2UvTwYsGFwEnpSfT46noOX
	74YcWhUAX08yMHyB7YGo+0X96eM2qfg0W0hMUYKCxaa/PCsSwMF1nKt/GNXSDR2Q9WnruTF/mQh
	QrfRA2f73w3vSYyu0ItZNefvYrMzLh/lSrsj8jI1LCiabXnX5qv9M8VHi9gOBPHAF2sUUd8wFqX
	bEIbatjNAkcwNZh2FWSzT3dAUSySWrZv2Tuw+xHzusmnTBh85dzzaCB7Kd2xRXQJzThSqSZ2CxW
	FeXSY/fiumrZToJZOsqTlUN5Fw47c1TZmyzlyn5afWTWzzE5zCshzOkVtqfm12OsMCu96mcii+B
	SSWbZtwT58RLfEEAaNf7tCcqfYv4/QxFOVIDr3LYcD2R/SBe5TP57l58v4ci8V1HAJOqmeKQhYI
	z
X-Received: by 2002:a05:6a20:4e9a:b0:3fa:7f8f:7990 with SMTP id adf61e73a8af0-41561f2bfffmr7832348637.55.1796580094929;
        Sun, 06 Dec 2026 10:01:34 -0800 (PST)
Received: from 0000.eml (n058152058253.netvigator.com. [58.152.58.253])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461206sm3858143a12.2.2026.12.06.10.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:01:33 -0800 (PST)
From: "Binye Qi (weearc)" <qby19981121@gmail.com>
Date: Mon, 07 Dec 2026 02:00:45 +0800
Subject: [PATCH 0/3] ASoC: Add audio support for MECHREVO WUJIE 14SAG
To: Mark Brown <broonie@kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
Message-ID: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2845; i=qby19981121@gmail.com;
 h=from:subject:message-id; bh=NVT1VGoo2imc0lWQeXtV5xcU+oH8Krpuxj4dBciq/sg=;
 b=owEBiQJ2/ZANAwAIAYHYt9gnm0ZDAcsmYgBrFaLNlfut35mxgmZDCGsHL81tBkg2G/LUxMPLo
 wWp4eM5bTmJAk8EAAEIADkWIQQXHgiXcGtpP/nT/t6B2LfYJ5tGQwUCaxWizRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQgdi32CebRkNaHQ//ZREWstmXpObVPKM7N0kF9teu1TrFtW0
 pG+eh1Ob+x3D5oRZ/eJQU41Kp0hUG+X7gI0pGFimI5dr2wy1pe6sOW0tpi4fTh5P0iFrS4W6d6R
 UaOEs248a3D3Bdlnxro9LlZpgRvM7bxrrImg3je3kfnPFmnP1nRYSaKUAhZSdRqnZz0DmdFnl8i
 OEsTxQWxyn6kmB0/fwud58nSkTyYFCMtMwmznAnkNyRQFp+Z3bQFn0jeQfHIYVFYU/pcoidxBM4
 T6ONx5WDwEJkh5i88LjzPPYw2egbaMbQIgrIMccSHZF/DW9G+/50t8vhMWRZApi5xmTr4Zdvzyq
 JQ3ludcRVpt/4SV4zyO37X5+SFh5FFLP2MULhC3DAb/xV59WndqWg3ErSPVxUetFns7LaESdoKU
 Vjjr8n5gR0bEaM29R9zj32TSq/ltXHiodpAlF05DfDBKSPsH2sLVOWxW5taqTs2xYyGrsnGHVuv
 3UpYbbWH2Y/16O2oh2XjZnBONaJuGsTXeCIIydju8iZgBbdkjupoMfh03+kTRQBfSpbr8NGRMIx
 dXNkeri1jtz5PKmTIXD41WeaPTEHKl3td0OSi1Jk6zVtOUhUI4ZvME4ay8Ap9X+EidM9X/QVhPe
 uEbUIOtq6bUJQvEV1mflVuLKBItw1DHD+DZJbxGD5nXmuQ0MdYt8=
X-Developer-Key: i=qby19981121@gmail.com; a=openpgp;
 fpr=171E0897706B693FF9D3FEDE81D8B7D8279B4643
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

This series adds audio support for the MECHREVO WUJIE 14SAG
(U4GPLNAV), equipped with an AMD ACP 7.1 controller and an
Everest ES9356 SoundWire codec.

The series addresses three issues:

  1. Incorrect firmware ACP configuration flag.
  2. Missing ES9356 SoundWire machine configuration for ACP70.
  3. Inverted headphone jack detection polarity.

Hardware:
  System vendor: MECHREVO
  Board: WUJIE Series-U4GPLNAV
  CPU: AMD Ryzen 7 H 449
  ACP PCI ID: 1022:15e2 (rev 71)
  PCI subsystem: 1d05:30ff
  SoundWire codec: 04b3:9356:01, link 0

Development and validation:

I investigated the audio issues on my own laptop through
iterative hardware debugging, examination of ACPI, DMI
and SoundWire information, register testing, and analysis
of the experimental results.

ChatGPT (GPT-6.2) was used as an interactive debugging and
development tool throughout this process. Its inputs
included hardware diagnostic output, relevant kernel
source code, register observations and feedback from
successive hardware tests.

The tool assisted with source analysis and generated the
three code changes and their commit messages. I participated
in the debugging and analysis, performed the local builds
and hardware experiments, and reviewed the resulting
patch series before submission.

Testing on a locally patched Linux 7.3.7 kernel:
  - Internal speaker playback
  - Stereo headphone playback
  - Automatic switching on headphone insertion and removal
  - Internal microphone recording
  - Suspend and resume
  - Cold boot

All of the above functional tests passed.

Earlier versions of the three modified source files were
compiled as individual objects against the local 7.3.7
kernel build tree, with compatibility changes for older
kernel APIs where required.

Existing upstream ALSA UCM configuration was checked against
the resulting audio topology. No additional UCM changes are
included in this series.

Testing limitations:
  - A full build and boot of the target for-next tree have
    not been performed.
  - Headset microphone and button functions were not tested.
  - ASoC and SoundWire warnings remain in the local boot log,
    although the tested audio functions work.

The series applies to the ASoC for-next branch at commit
92c8b08bb15f44e23aa616700a380293a3eb0c35.

Binye Qi (weearc) (3):
  ASoC: amd: Add ACP ACPI flag override for MECHREVO WUJIE
  ASoC: amd: Add ES9356 SoundWire support for ACP70
  ASoC: es9356: Fix jack detection on MECHREVO WUJIE

 sound/soc/amd/acp-config.c               |  6 +++++
 sound/soc/amd/acp/amd-acp70-acpi-match.c | 30 ++++++++++++++++++++++++
 sound/soc/codecs/es9356.c                |  8 ++++++-
 3 files changed, 43 insertions(+), 1 deletion(-)


base-commit: 92c8b08bb15f44e23aa616700a380293a3eb0c35
-- 
2.56.1

