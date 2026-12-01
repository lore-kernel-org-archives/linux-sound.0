Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153101;
	b=WyOOQ3hJUGYCigXEmuuyiF5EiiP4rSrWYMLDE9SpgxFDge8qlhIzkCQRwlmLTff9CR8R
	 78LnhIBZho0NBe2lR2e5YJwHIjgwfKZx+HPgzp/bbjtQcnVse8kE+052T38935EHBt2oa
	 igsWWfC81o3dXY6WpSo40B2vC3VYmBt1cpBGMt6t2Y2D0OMlhqqRXGjcRDcV2GpycmTh8
	 sysyJrHw1JgmKu9dhWefL6mJnEf8r94sLT8bisjScyhvZhKwoLE0q5/676J/6R+UcbDPs
	 zYDUW/R7NpS11zWSgdDVP9tGh1r/9XFeulcTG3lrWmJR7JMN1xVU0QgDolyvL5bILgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153101;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7fkCl9MEF2MMs6rNVC25+5yvo6MpeAjkMMrVCRNCGEk=;
	b=N+nnX3xlA9SI/62zda5y/9uGJUZELVJ0BU/amyNWxVTAyo5YDQTFF0X9Jvj2yrzpfWPV
	 ar2qw6DByk3yYPIB9i7BLPnF0gTOEE/nPA2fxgv6gIgvabo5FB2RwiUhO5a+TaGzepvsv
	 rHgAc/j5B8wXDGzuFNNszWiZuRL8eC1zBH/mr53Reh6RbE5/gtfjIEtpoichxcmZhY5BW
	 Af1sqgCoYdNxqZyNfkg044hijvaCjt01dbMTSy5jAo/yEnh17lrMWQ6xmUI3OTa8P0WOL
	 FlkyLy5P/rn8fngw05FdzvtTwdVbQDAJ4b6szk7y7ok3QVP537hIadKdcp3C2G5/oSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA6LA9HI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24A5606A33B
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA6LA9HI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153101;
	b=pP/4k6sdk5gRkpuSXhy4wrFkWLD9UA6yYG2HRuR8jlcV3Qy3PnozqDhUtT5sAOq5KSy3
	 DBkHd7DgsgjWkEAgsc58bwhHJxc73RxAyPeijZYaz2x1736qqwI3xDaO1nvw4Ma8Ar7az
	 0a4uoKmGgqLZW/ID1sRHonMsmMxiyIeXqwN5xZFRxXYnSwBnpx6kK68MmN+pHO4zH7+e1
	 +6jH3o1jkuET3SoZ60WMLUFmrxYLcqC1dvovheHcyljOewZOaxbUPslbPTeXCiJUpQB8N
	 ZQeCad3NpjqAjL7s3ajtaH9it523mJhIU/ooWDMy3SgOWJboKEc4xmZMKOVNtcJpQ/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153101;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7fkCl9MEF2MMs6rNVC25+5yvo6MpeAjkMMrVCRNCGEk=;
	b=2KC96TWEkatqfMFeKq1gTE9VgocW5Gjk5gcHMUhLUxQLroKyK+bYG7BNWwIJ2SVvN2YR
	 N0aNoiCeqP7v15ee2QzqpwDKYGSPZuR76QYQO4X2CXmcUSMBCE+1Qn00uEA+4lCGHRqVo
	 tAseHEcQE698EKElbxBaBBdRUbbxxJPWZNfXmx5DgxfsrCO7/3TJfDS/kZZeF19CeOf5A
	 TIrortTZddxzXDTIx6g8Q1KGS5xlsaVd6173+aMRvrkupknbLq9ddzwDQoQxGBnizDIhS
	 OAOGXrwBkuZufUIpm2aX2GJg74aguGibVQFJ1AhChpoTanp/zQqlV8vrS5QmLsx4Avw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A29E1F000C1;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153101;
	bh=7fkCl9MEF2MMs6rNVC25+5yvo6MpeAjkMMrVCRNCGEk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aA6LA9HIMI8LGbgeDXHza52P4X9Vp+bQcAY+PY58uFkLsV8DxKNXihs/rGQ8btjz9
	 0My6QsIqVZfFqjXCda9WauddmPluFvDBONa3e8Dfnsdh9l+8UfExhgERH/r8Fyhq1D
	 ZCbIzgAVSQiFWPssA53oLALh4XXPC7yXTTxkf5KEpVu55Q8X7IGmP6+oVFU1FMsC+Q
	 lvh7MLnCWS9yc3zuSY7RdZFtxG4ANtboTRvxxAbCcm2l4SPGP6nB4v/6xdwuM+cOxx
	 yEmQmpdaGX+D7DFCVFij/IAnUWImsY0Ovhac6jL5dxvzLVDddxrWJLiYTdPKF6mduY
	 3xnQO2N5CdgRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B9974EFE2;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/6] ASoC: codecs: awinic: Fix component re-probe
Date: Tue, 01 Dec 2026 23:24:49 +0400
Message-Id: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqAIBBA4avErBNSwqirRAvTsaaFxdgfRHfPa
 vkt3rsgIhNGaLILGHeKNIcEmWdgRxMGFOSSQRVKS1VIYQ4KZAXjwnOPwruyrrSXzlgNKVoYPZ3
 fsO1+x62f0K7vBe77ATalLtlyAAAA
X-Change-ID: 20261201-awinic-reprobe-fd4976f1dac6
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153095; l=2043;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=BsPKgFoUEM3QrBfZcayHsmui9h/fuMyNGa3fIkbuMrY=;
 b=xCVIfS6OqfGK0Xn9CnfyhGVvB4qpuFI0mUNPc18Z5C/ORX3HfFBIOCiD5z15inm75w7BxtitH
 mSGAtwFa/j5CCjWN+MwdFNWN+T3rXrGa/KoDv18ngRQRuOmeOoqwIpb
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Five Awinic amplifier drivers load their firmware file in the component
probe, which runs again on every card bind. Patch 1 makes the shared
parser start from an empty profile list on each load. Patches 2-6 free
the copy of the firmware file when the component is removed.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

I noticed the problem fixed in patch 1 while reviewing patches 2-4.
Patches 5 and 6 apply the same fix to aw88166 and aw88399, which have
the same code.

To: Liam Girdwood <lgirdwood@gmail.com>

To: Mark Brown <broonie@kernel.org>

---
Arina Kharlamova (6):
      ASoC: codecs: aw88395_lib: Reset the profile info on each load
      ASoC: codecs: aw87390: Free firmware copy on component remove
      ASoC: codecs: aw88081: Free firmware copy on component remove
      ASoC: codecs: aw88261: Free firmware copy on component remove
      ASoC: codecs: aw88166: Free firmware copy on component remove
      ASoC: codecs: aw88399: Free firmware copy on component remove

 sound/soc/codecs/aw87390.c             | 18 +++++++++++++++---
 sound/soc/codecs/aw88081.c             | 11 ++++++++---
 sound/soc/codecs/aw88166.c             | 11 ++++++++---
 sound/soc/codecs/aw88261.c             | 33 ++++++++++++++++++++++++++-------
 sound/soc/codecs/aw88395/aw88395_lib.c |  9 +++++++++
 sound/soc/codecs/aw88399.c             |  7 ++++++-
 6 files changed, 72 insertions(+), 17 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-awinic-reprobe-fd4976f1dac6

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


