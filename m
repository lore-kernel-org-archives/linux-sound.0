Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796803417;
	b=3Gh8ikgChlDInpL1IAmHlJv9mscpy6Qc8u5rvG9iJWDH0tUnZTwvogEMI0SPjOIytead
	 a+tAu2RilYKYREejgSFCiCYs5gdhtGPYvzWvesqIgirfff3BVcHr/tmc31PIyKcU2sSCr
	 e7ictyROeKdZ11W1Gn1lZsUGqI5LeHE+xwNHc2p87v+s9bmvAwcbDanf5e5SHaB8tV0QK
	 u2J+WqfN6hb6Exk2+oCfEbqpejWE1VkEV7RhbZ2JKq5+ziKMNn6Ed/h0Uy7+HKBpS4H5N
	 sze574vibpipM7WM/82E7YIRmYtLhvtuVGfJGL7D5H4tsMXYFC1RtjRWwkEdnBmwn8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EEV88nDgry6sghYeCnqkAE4ch1H2qBrgxe7OoXmXqCY=;
	b=3Z00ZSfX+0oyRaXEumNcF6Na+kioOSrB/M/639dNbs8bX2Li9X0oaCypQIV11iSc1bvI
	 f+EvO7tGJs5ugM3R01sIc3HCGMJQvmcSObzw956vy2MXLS4Mddx6+ZH1m0QHToYOffJsh
	 sSQFWJ1rNv1pPvKV89bz0APD0G6gk2Lfk+UPfPYewllJRXkUbe6PqJ2fW8jX9l+Po4Rhg
	 +/TgCK3sHE7KmcTuuM3OErmJBQqwZSyEWXLv3NLQ8UIEip99jAEneU/rve0F2HdWdRZTD
	 fDYzuioQEkrKOQZ9XHMzbSzbTDq6TevkHOxBpQfBnS7Hc73IBMnlijxXVYjtMKE8J8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N223In65;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3394606A31D;
	Wed,  9 Dec 2026 08:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N223In65
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796803417;
	b=em3hZoPzqXKccGx2XWicVp3rrxDZ3VsVWJeSA1mmsNP5QEhJjqa0Cc9SJKxtQ2HWv/Aa
	 JEbSjkKdAd8HJfTnXYHCr0cVy1cJWNa5Is8bmKI+Z+UfSnmXF3P801Ca/wUWy14DCppjv
	 RtF59sELeZK0kVEc/98naxrxZ4/jwCrlPrp2K/0Rdp2S4AnG8SF3xXDWelQGVi6KSxB4i
	 VDNTxMd82fo/bZzEAVX+us1xKfPhzf9fPaMJVrPInvA20c285dA5QBuuN98c2LuqU639o
	 wpKqsSB12g2IlZjetFZbB0c4vjhg+d4C/sXFBFm1kJ75bfX/0/lSHwtTdJ1eF/8lMYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796803417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EEV88nDgry6sghYeCnqkAE4ch1H2qBrgxe7OoXmXqCY=;
	b=G/YvtRrx0TfrjGmEsoDgFaUKpYZVpUjr1iDuGxYTxZZntPLn3so6haA/bIyTo3gP2oXj
	 vPxeIk22yiB0sksig8JLRgkgPwv5JY2T/lvUK+B1huhu9iwQwC0gldQwsCjiXrvWEmhz4
	 mSZos7D+vF619HahNjJbH/IFlFYYuhQ+QM+Ts0uii3yIs+N8adFSdmoLbz6ivmYLgCqvX
	 NUElf78uGh7cUB8gzVTadqsMDMxKkwIcqjJ78lJ2jdFyuDUm+egZir9Hk5tnVyimCXIcb
	 PqVBbw9O4aHTYAwadxAZ87yIq9DMGSD8OJwfNnjzjJB+hZa7FMrZVjYFBGLEgDwF6/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD19E1F0092B;
	Wed,  9 Dec 2026 08:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803417;
	bh=EEV88nDgry6sghYeCnqkAE4ch1H2qBrgxe7OoXmXqCY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=N223In65RpycO0lRr5dCjjU41wKo+8pl0mW7dxRGPFoIjQhYtd21jBzvhjVORy0Le
	 H0zaC16iLr8j84ze7hT0qlMbhGrOlfxfHlegNwqMMXVuf6DxyY8WPKkyjdF57OWd3s
	 uFzUgNkwH5metJOQTc9fvXEmoGBlGgHLsf/bd3ckIQ3ROEIf8qKy/aRUCLc2+nhOoq
	 2NdkW/K5kAcpk/nAACdKNKf8NvZslZ9eo3wofdTkuEbFfM/GvJjvVGjcDR6AigphIT
	 5DZxFYIhoxB+DxvdPgNxlgIM53XE3L5g9lucNhB7ZPBkHjUg9+KMN7KDl7GLBDHjzT
	 2ORQCNcRXkp3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2AF17517B0;
	Wed,  9 Dec 2026 08:03:36 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 09:03:33 +0100
Subject: [PATCH] ASoC: qcom: apq8016_sbc: decrement mi2s_clk_count on
 startup failure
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
Message-Id: <20261209-apq8016-sbc-clk-count-fix-v1-1-4c1449d6f90a@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBCF4auQWTtJW7RRr2Jc0OkAo6ZgB4wJ4
 e5WWH4vef8CyllY4VotkPkjKkMqsIcKqG9SxyixGJxx3jpzwWZ8n431qIGQXk+kYU4TtvLFUx1
 sfYxtpOCh/MfMZd7at/tuncODafoHYV1/CTUHVn0AAAA=
X-Change-ID: 20261209-apq8016-sbc-clk-count-fix-53b134dfdcb6
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Stephan Gerhold <stephan@gerhold.net>, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796803415; l=1622;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=KN6fdyGKuCHrea/c8cCvQw0KILiTz3/HL5uotdmMK3c=;
 b=xmLRttgSDXcE8lgIi9zlqMZ0paU+JGlWmMm18n2wVP1CKBKbvPWYgH2XM7Oc/tapBvrE921gp
 w1XuLTJXo5vAXQmkyp++1AGZUkJiW4E+VlhGiJrSXqMlYPgFHHcG257
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

msm8916_qdsp6_startup() increments mi2s_clk_count[mi2s] before calling
snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However, ASoC does not
call ops->shutdown() when ops->startup() returns an error:
snd_soc_link_startup() only marks the substream as started on success,
and the rollback path in snd_soc_link_shutdown() returns early when
that mark is absent.

As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
at 1. Subsequent startup() calls then increment it to 2, hit the
"> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.

Decrement mi2s_clk_count[mi2s] when enabling the clock fails, so a
later startup() can retry enabling it.

Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 sound/soc/qcom/apq8016_sbc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
index c12b699f9..9677bf4c0 100644
--- a/sound/soc/qcom/apq8016_sbc.c
+++ b/sound/soc/qcom/apq8016_sbc.c
@@ -206,8 +206,10 @@ static int msm8916_qdsp6_startup(struct snd_pcm_substream *substream)
 		return 0;
 
 	ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK, MI2S_BCLK_RATE, 0);
-	if (ret)
+	if (ret) {
 		dev_err(card->dev, "Failed to enable LPAIF bit clk: %d\n", ret);
+		data->mi2s_clk_count[mi2s]--;
+	}
 	return ret;
 }
 

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-apq8016-sbc-clk-count-fix-53b134dfdcb6

Best regards,
--  
Devon Openheim <devopenm@proton.me>


