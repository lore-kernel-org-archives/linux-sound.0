Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348413;
	b=T++HC2MqV6YAgzhkNLkNYTHxZZBByQBrAmND2ruPbI3r+g8UJ59+byL0nJ6o3w2bFjL+
	 2HUz+TYap8xSFpTSUalpOIyrOsQS4R6pkGXuGAOGuOPUbDvkAUkIp2mDNntiLHQHprOIR
	 LV3MGoU8jExmRRze2ZUPKSXj4MPfZx2G+p1Lz09SH3GRIKDOPLWdjKOV1AcDfnlWcxP5O
	 uPLx4WPp45BCeFwjBXcS8HHoFDY5HNlSQUNaiJsJrEsWbZ+Sp1BknMfWeCRYUzdQUdyUF
	 rK1JoR8neRNpMoAIjWJQq/JnNQLVNFlF5HX/9amVRAB4D2IL9ok853NvqYRXB+49vbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3cJhDEeeO26MNxDa2BsCu+7/keIpkFPz4yY+YwJkAg4=;
	b=qzKmTxfEzzAWC5sSGeQHxKbCtlJ4VfC4hcHD9MQosIHWAaeJUNug8S08qb6Yobg3k53W
	 YM/zi+YWtKJvzs/BwrsgPYB87XXOZ5C4rtEThkyGKKnIXTHjYuYdvzpREPCKjfx/DIwx2
	 nZCnOEblW+d7NogF5EM0jsTMI/A3Fvb+QnC3akQriVrSpiV55EbO/+sM5q17U+ZH+/AvT
	 7uPHEiEPS+VGMXm3T7Sq2BDQF9KielASBtcWj6nDNXLPjQCMgYZodSMzS/1yKJ02KTClU
	 0Dj3BQti26YDkvFyX9ztSr+0LiQ7HAJbeUEPaFYEmkN1EsPUZOBICiKWfdKsvOgUl2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mb8hZnNv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEFF606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 01:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mb8hZnNv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C75F1F000CE;
	Fri,  4 Dec 2026 01:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796348412;
	bh=3cJhDEeeO26MNxDa2BsCu+7/keIpkFPz4yY+YwJkAg4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mb8hZnNvbz7h5vaS0S5han6nVA6a45fvddS7LvFBZEXqiXTFDCZ67YEt1ku1bWEXj
	 MEY8G4Luu6HYe/GWF2hy5WSHyUil39rAJsTeMspxxBm6LVJKa7UgT25pXf+1ZHx9hF
	 XAHXg+K/QFjUmW3pVw49voQDN1uwg3I0C2FezbH/M4Pj0y9SLC+cfyZb1BS2Ax/myw
	 ntUdMKH9jPIl5RLQf+yifVZoDenod2j2RFx2cmzjJbLmgTAUPfjYyy4ulUzmDMCtn1
	 xJG2Wdnh50bmeJuKvUcFcGpmYqUcJzcfIhC2ehPYZ8rryvl/xRmy9P++KmMNUIUHoq
	 KTMR39IWYxrjQ==
Message-ID: <sashiko-outbox-248906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Restore the interrupt and RX
 queue setup on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261203-slim-ngd-resume-irq-v1-1-05a85b6da1fd@gmail.com>
References: <20261203-slim-ngd-resume-irq-v1-1-05a85b6da1fd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:40:12 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] slimbus: qcom-ngd-ctrl: missing Fixes trailer on bug-fix commit
--

commit 46b8b9103125a7f80cdf270f5d90ffce117560c0
Author: Fabricio Akio <fabricioakio@gmail.com>

> slimbus: qcom-ngd-ctrl: Restore the interrupt and RX queue setup on resume
>
> When the NGD resumes with its logical address retained, the driver only
> sets the DMA and the message queues up again. On SDM630 the NGD's
> interrupt enable and RX message queue configuration registers read zero
> at that point, so no reply is received: after the first runtime suspend,
> a message waiting for one times out.
>
> Program both registers again when the interrupt enable register reads
> zero, as is done when the logical address is lost.
>
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>

[Severity: Low]
This looks like a bug fix for the NGD runtime-resume path in
qcom_slim_ngd_power_up().  Should this include:

  Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-slim-ngd-r=
esume-irq-v1-1-05a85b6da1fd@gmail.com?part=3D1
