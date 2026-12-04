Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407544;
	b=IlHVIK6aJoeMjtgadlIRJZ7EGSH8ppuodxUdWNI5GRkudsre0YKrnSaCihLPhmVNlvim
	 RhxUAy6u9sHsHuGGHRGqoxPY/fbj/KxXmO+N965/PuO79wsKOQU0/9GmrngR4PFuxvYaV
	 1mBhtJ2ZR8e4e1Ish+U4F0GIZsJgH1aVyqNt/gYOFOmUHMCbDjcGotHH1Cor7f8Cgckr3
	 IkRiL+R+wmMXbCUFp1KlXJ+zwkB6VD/c9klAQwbEvlNsYmfyHlsEB4UT2FsvSITBVcIAv
	 GVeYbhUEjlJcW2yHc5VoqkJrO2AJW3zHFo08M616UPdjnRXoa+6+vJQRTYUc3eppymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407544;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RCB2Gal4ys9VJpmHigyKeIPX1T1FGjxGrXtHGQI7a0w=;
	b=UrhTY1azWx7evo5RjvQDGzgIEv0+Wnq81zPKzPf7RTB+xk0LFoa6mcPH5eUxi+i2td3Z
	 C1VMc639VkaA6X8juWAFEbTkL7ZaJfTs8RZEhI3rImS3lk8aKUiQizaGluAqjikfIrxL6
	 303PK6mS/2bGwDNc7rdExJXipkvzhzofufOkKgzAhIoCZKCG1XFZYCCoZh4pOaHokC969
	 o1sd8vOJeErbxIC9T1O9ZhB+aXz1Y/eAXp+U0CyhBbpJztLpw8TBl+48dM4dKAzI5Cm+q
	 QIovF9hGCAEqaL4cG2QWuoPQekkNg3inVMUUsKh4zp6QhHrvce4i6IhnkWGcrWZ4yuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTysiah3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDF2606A68D;
	Fri,  4 Dec 2026 18:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTysiah3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F331B1F00A07;
	Fri,  4 Dec 2026 18:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407543;
	bh=RCB2Gal4ys9VJpmHigyKeIPX1T1FGjxGrXtHGQI7a0w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PTysiah3WszmT2hBPjOKv2GBs/lPqMOsjxCaoFyphYL/2Zo6qzpWwJO71VRxnA1U0
	 oN7zqgeItxzWZ8FA3PMWgpTSIR6E9l/afF+2bf3pUpUGAoniNAp4bsVcXbM5kLp1u9
	 PVQNPEiuzSJk0sI42QqbVS7xSGvG9VwShTF+TUqwhTS3Ig5dsgHwc4ENNr9FJprj/i
	 Expuc2HnDA8uetl0AxaDctd40qPdE4gYTtLbC3i/K4DPQKJA7o9tBAvlHF7jnUdvVC
	 25c6Sy6Sub/CdDsxK9EuIXPCThaH529eOD1j6js7kT4fMSin63zIyfH9vH7Yum+vcp
	 1pvMOxpf9c3aQ==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v8 0/9] ASoC: qcom: Add shikra and Hawi LPASS macro
 support
From: Mark Brown <broonie@kernel.org>
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>, 
 Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>, 
 Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 18:05:36 +0000
Message-Id: <179640753686.164407.11684109503869201706.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=308; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pL8r2Zq0cdwAl1vLp6XQL+BcQJDilq1FQzHEbEA6Tiw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKFGT51iaSrPlu6vGBz9dKGbU1lJ5czMKyXWPR/X+Arx
 QNGv9mvdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi21gYGdqKmTJVls+v3Bf0
 M7tRrbad42z1ocknNJcwrg3dzGFQ94rhDw//E5ZZTg/8/SpZFp26qRS03nuD+ex8lRMqpmZvdDa
 tYgQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> This series adds audio support for two Qualcomm SoC platforms — Shikra
> and Hawi — by extending the LPASS codec macro drivers for version 4.0,
> and by adding SoundWire microphone capture support to the VA macro.

This needs a rebase against current code.

-- 
Mark Brown <broonie@kernel.org>
