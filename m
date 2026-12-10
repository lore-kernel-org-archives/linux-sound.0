Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889300;
	b=JbRy2547BgKFu2mhPLwsut6SPGjH4Zc6SLbx7l7kGQHVfW0bgCfnEefMN0yVausWM6YU
	 C4DkPhQIVle6ZZcYUd6WYrXxwndoqy5TFCAAiMqI5X3KE8+Id2r9tscfffGO2iGh83g25
	 kQ626VWWPP9kctqPPqLCKeOdOSQHAZipqm/yS4S8fZ4fsnx69pi6D8eHWMLkwj3ZRe17D
	 ZsRNehHzHX3wYnqnaSQ62YMj6N4ZtAzs6DwS2Y4a4gFwoUVp/cY/693klYXgL2MlrJx3i
	 wap4BpyO++VMCioHSAZIMVpT+zOsp2bS4S0vDQOeeTNRcpGB/blUWP587Bjbu7t7nwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889300;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=LWE7e3iGt6aMkrpkQppT8T+hWuNuKCuKM8kcX4xR4a4=;
	b=Dba48JlBiHQ5GBSDiarf9Ym2JZ7mbiQbfb652kaBeeZtcS41vtOJx38dYNYTmJDB3sHJ
	 PWM7Z2OdLQs/w/stlulH7YeO+oJNxtQLRvsPHauQVYDr7vwl0FlenaK8MJVmXeNEu/s2u
	 /CPvEQgPi9pQZq8FHO5lV9S0DoyeVHfpV6Fa+9N9PLRLYzHkDpqaq/bNjVPNUSFg7cT1x
	 zLt/4+lXZTeQaMFrhjoLj64U1kng5sAShB0X5XV57HhsVX0r72ykpH1E9EJe8S1PR9E/D
	 Q2kUGQEPqvGpZ5H+WWi+Jv+j7u7GiycC7QFNs1YrWUux00Bx/Fjgda/p/y/st0Bk5Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW78W20s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02B3606A327;
	Thu, 10 Dec 2026 07:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW78W20s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796889300;
	b=oauOVQanLpjm3JmKSsDVWL37FAsEHnynkDPlOPSrxsDlYCTeesbJuNeYQSU8wM4xmn2u
	 PcsCjWh1WIZ3RFQ6rsd8yhBssZLaz8NCJznRU8nco0upPyN3c2DxGNMn0MRuZauQQQPbQ
	 x1Y4MTkAZMyo7ZRc061jI4/0iZ+j8XoQudpvm0fSn9q3YGgA738xW8WY/Szpma3V6sQmT
	 FAXwOgSXCJK8GkVSINxJ+JUmdprqlKPnPdZzjoNtQ5uxXW4XODt+tZPBX2UuxQpZDU49W
	 iSs4IGSil75eeUJGhm1OqzJl7rI/DaZV14ZB3U3ZVlhy+1L3nCSjjDJzPXDJ6iVtrNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889300;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LWE7e3iGt6aMkrpkQppT8T+hWuNuKCuKM8kcX4xR4a4=;
	b=QxRHX2RAcnDH4LCS/KymyVvNvUBS2/fDmV5xyjHjMYTDsOapmt9ALXK1eXUmQtw2uSax
	 mXKCdubiCi14/ypWH4r6gWeC8zrMB/0bpuGNYRk0oi5X+Dv0KvJZL872DpBCveWv/NsF4
	 UxvcnsfyIBKKwOVPBNz/Tlec0sMqy6hWfeLm9xkGlUFQPeP2gUbaHAg8JhMEC2NG5I/7D
	 xOw5J/rbJL/WaV2DSG86lrhnO3qXugdToCE/mHG29S1weRnmwfu8vaja+39El8gIkPy+o
	 U/WcSLfNy3y5x/kmXvACP/id+3BWUOSxLWAozzFSepj1jfGQ0V0BKCQnWlZEpJg95Kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CF2A1F0092B;
	Thu, 10 Dec 2026 07:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889300;
	bh=LWE7e3iGt6aMkrpkQppT8T+hWuNuKCuKM8kcX4xR4a4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WW78W20sngp9C7B2FBTFVD8TSEuXLGIqhSZ6LFFeYUzmf2QfruDnjFiXz57y/J72o
	 tkmvtFo9ghiZJ1Hv/+HfSvsE4mZ+r6OYpS1DCXNs9qSvu5C80kRgL5vsmXJnc6u12F
	 ZbrbOhUXnQniai6vwFYdGhdAfUrBkKf/uQuCrN490HGFDcQ90QSmx/irV+WHNUqewS
	 if5AkJCq0vuQ/pNNXzaVBX90HLJx6WEp6xZbhRBzXDJMU3XBcOIzFdXSwUpIGgpblb
	 HFmK5S2GD7wI4Ma1DqMAqco9cUz5xR2u+yMsIoE/bZkP5Z5OiXFOdLET8MKZuxtgh7
	 dUXtE7MZ9rtWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0991051E54;
	Thu, 10 Dec 2026 07:54:59 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/2] ASoC: qcom: apq8016_sbc: support external I2S codecs
 on QDSP6
Date: Thu, 10 Dec 2026 08:54:57 +0100
Message-Id: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm0yLcmgXsW4GDpV6wJwioaEc
 HdGXb7F/yu4FlOHc7NC0Y+5jUMFHRqQRxruipargQNHYgqYptcxUETvBXWZUcasgh1HTq1kpe4
 EtZ2K3mz5fS/Xv/3dP1Xm7wy2bQftfleaeQAAAA==
X-Change-ID: 20261210-apq8016-sbc-ext-codec-7262a3cde179
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Stephan Gerhold <stephan@gerhold.net>, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796889298; l=1000;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=zY+Aycbuw7Ax1uOC7AR1wSqIw9AcLv4Qg75xaTPaNPU=;
 b=9mQsqvVOIrSVu9TmXWs4dculeyLO6nsby5iTG4s5BYt4H0ZVYr7gF+5w+9OyygLkenPdTLOSk
 YZey2v7S4ZGCBCTlj+nXoDe91jW5BkxwVgpi8di9KNdl2D9ZxxJCqdt
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series allows external I2S codecs to be used with the QDSP6
path in apq8016_sbc on MSM8916/APQ8016:

- Only set the default 9.6 MHz MCLK on the internal
  qcom,msm8916-wcd-digital-codec, instead of failing with -EINVAL
  on external codecs implementing .set_sysclk.
- Configure each codec DAI on QDSP6 with
  SND_SOC_DAIFMT_CBC_CFC | SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S
  and MI2S_BCLK_RATE, ignoring -ENOTSUPP for codecs without these
  callbacks.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (2):
      ASoC: qcom: apq8016_sbc: only set default MCLK on internal codec
      ASoC: qcom: apq8016_sbc: configure codec DAI format and BCLK on QDSP6

 sound/soc/qcom/apq8016_sbc.c | 35 ++++++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261210-apq8016-sbc-ext-codec-7262a3cde179

Best regards,
--  
Devon Openheim <devopenm@proton.me>


