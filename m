Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685552;
	b=OT6l+eGxMXEzKo78aeJJzTMnJKhtD1Th3E6eKzFqwOvViLJrxuKcRntbY0lYMgv0DZ2O
	 mNuzu9YR0JHaBPtCtAah4UG6OkG0rZgGIdWDAXVF4ENh+whHa15AYTMH5W+72OM9eF2kP
	 CuxL28G4szQQm1D9zPAKJVElxcRXV/D1FsfoMcCIOp9NmqMn+ojHqfXgQhkwt985DN4pl
	 i4ayvlJPUpaRmPUuP6ZFvoHEUdLopJNfh331CYxcJkli2nDK5FnNopXupA67gErGXtaVY
	 hHxeGexatGz7lQU5T1IGn6Sjr5BBHrI9DaS7s+ez8U8NPD6r9BZanHuomVehDS630Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PDCHO1tQwRdZYNr1qh2QkOZWuJx91NRsBnt6fFdxE4Y=;
	b=fUfVAKOgNsBQCunZyjh01ouIC57M4/2JD3fd1JxRVj3L/H73p6VhOaDfh5YuAR7yBrWY
	 LmBdxMaLG+8AT0sbMgkUAVSsDCnnduJx1CpqKFpTTxBUv3qAooIYiXs1l3gFkVHcQY851
	 uJkRrvW7Z9DtudLAi48mHNgEloYB9AAacN4W0o2nMYM07n4NLX8qSF+hVlf+FpoQ6LAb3
	 pvmbmPHfaQ2Y4co7PZb5YrNdPmDdMVqPscxJvboWYKb366H2PokodTO2XLyip531hdDV+
	 xhnRvFGAUhENgkZ3lq2hcKuhYTp6F4ycLBOZ+k6XBcSNfz9ISAhjnvBNgEZZZ/Uj+ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPSD0mhm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1456A606A6AB;
	Mon,  7 Dec 2026 23:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPSD0mhm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771871F00A25;
	Mon,  7 Dec 2026 23:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685551;
	bh=PDCHO1tQwRdZYNr1qh2QkOZWuJx91NRsBnt6fFdxE4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPSD0mhmthwpYvxJqq2ITqKDlRY2rFVRoSzmeOkbFhaJdPNNKs1K07Bifeyj6wuo3
	 XQG2UXZBTp61SWAfUmGtaZbIIFvAygVnVVd89DxrmaWhRSS6hS3IunbXuaBKhO1A7K
	 VbV//r5Brd/buhhYkh74k6WAhk1l3FluVUIHbqZksc8Z3YF2kF0g9iYhUkSBC6TYEN
	 otiVi8A50dMSO72i4MREk0zouASYJlg4SPCPomgNwu7kb2cWbVp2OrmGyjtNgZbExE
	 mDzktsIl7lwmvii0JCbIT4KJgiAMq/5XYBes2DQ6TVR8qjiTbgnN2aAEEVdXwf/4OT
	 WBvFZ/rm8Wsuw==
From: Bjorn Andersson <andersson@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/3] ASoC: qcom: sc8280xp: decouple Arduino Monza config from qcom,qcs8275-sndcard
Date: Mon,  7 Dec 2026 17:18:45 -0600
Message-ID: <179668553341.339392.4362669196990737277.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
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


On Mon, 30 Nov 2026 02:20:11 +0100, Gianfranco Mariotti wrote:
> Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for
> qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
> switches, DAI format, and 256*fs codec sysclk setup directly to
> qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
> compatible already shared by Monaco EVK, Monaco AC EVK, and other QCS8275
> carrier boards.
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard compatible
      commit: 82916ec855fa34b4eb7731f743f1e5c80f9d7f1c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
