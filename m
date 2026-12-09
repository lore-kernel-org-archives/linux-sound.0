Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817882;
	b=dYGmYzAqcorAX7Ep/5j9t8n4qXIPRSqsaX+BKr9XGJVJwiNdfhHq9kNL1TqWilyageMK
	 tY2tt4B6+XZGJPzW6MJxCy31kkaNemDd07ovKMRoS+RXtrHFeay4uNxRDm4m3EvfdjtD6
	 QDfJOg5SEPWX/IccTGdS67Y0gjFUNAXGkCUZ6JKG1mysk7dM4BQ0HpwKAvnW3yO7QFdMV
	 T+WnaIXCyk0LheindlYkZaykCYa7xSliVGcJENvwr//nl0BuTUfZOKpHuuVrtyMa3Hfim
	 2s5SCG31hpOTTCrsxGtx79n6kScUo393b/UZ0tGpD0abbaaAM8XjRHyuLQ8eVoN0kGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817882;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QURvLXTtxElf+grmIYDWgqZRHO2JuG7BvoeYmfKG3P4=;
	b=WWDyoRktHYxKawid8XR6oOKsrGOi8LuVaUR087AE3Wfk/6gyuno99h4g3yB8Nw71LGeH
	 AgH1K13X21Q3lHNlvPDtlcuAJXsTChwC4nGmteuJ6whh2dGQachM39CfdDVL0imcsu5Vv
	 7Zfls/Sna6ZY4L3epgZZ8Uhx3a3+T64WEt2WFOjv5ZOmAyZ9sFhmt8iLtH2M4jA7S3XEX
	 WksrxeNytsZWKypfjRbszRwP30JBD35/FzhHK041rK1vJwRSNOzNiTccHRpXjA8GmZrSx
	 WIuI8sP+Yb90ZRBV7Y4oUc0y494R7+qmD9VvIdCG1T61FoKhHfuAUkQCVP1HOXDrzZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbAENdf3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7CC606A31D;
	Wed,  9 Dec 2026 12:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbAENdf3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796817882;
	b=iMfxIUVNFWu5hO5huIUnwSsY7xgQFKDEOTCp1HQ/31+Ecm0jMCJTBm4cRgs/d12AnH1P
	 YQ4oKWmI2aUjpRn5le7QdFAGZtGeFiNTsbblWv7s8W5ASwgaaUCE4ESDdCP5UX4+zXAqj
	 i9RUYasnlgFN6/DcE7p1wpw0rK2sDmvZDuzOV7nzLNm72uyD9yHHQBQcmd/tTRxkvQ1Yf
	 gC4Dbt5aV3YCkvve18nlf3CsJ1YvOGFIBekoSC8/VFU/YAO8pHudiOLp8zCZZjcO0K7CI
	 071arhKYlx7G6T5Q9Vsf+NaioHTWM28liSMgzdy2ojDnYE0/tIooUhYgnJtIHoaFN4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796817882;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QURvLXTtxElf+grmIYDWgqZRHO2JuG7BvoeYmfKG3P4=;
	b=bILXHKBwmkoCKt+G08YQ4PM0Q/8rT4TAgErRVcxaygboeS/4DVNkWCMbY3AidKtiZtjz
	 yAXwG8Fs5waEkcwTVKhuTgwtGhnXd2WSjNXyLdrIqyL83ExfgkhoVr/mVNkdBfpDZ9JAU
	 92zlHmYnPJbez3j5HpD80Cux/eoFwuw4H+w92dDAntmObxzBRwTpH3YIswjkZPRiDQU/h
	 FrAakwy0sLnLE8IUYnrDFO1QxraNboLIXQzFbsRbcvwlvHEepDdp9K0ZZvVmCrVmT2y7E
	 F5zM46xAhIQmnw23AmZ15RiilpKj93feNGetlqD6FPTaRCCbMb+tO980bck1+28kPxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 654EF1F0092B;
	Wed,  9 Dec 2026 12:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817882;
	bh=QURvLXTtxElf+grmIYDWgqZRHO2JuG7BvoeYmfKG3P4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EbAENdf3x3yKyHPPT+J2L/uwcWVXKglKA28SMXGxEF14GLS1fpdQR7+Ju28FYyrcz
	 I8VftHx0AWflyTiYUA2jy5zn1j2f5u7XQtspz4EPRCERO6jAWF5x33ZTrKEyQZob62
	 jdej3cQSMJ2Z93d795jRK03y5988nlsQiwFD5MJYmo4WaJDWR+BSPRbcw7WMTgJEi9
	 M7Rlm6VhUaIdZDbvn4ZbcI//9XeBR4Mn7PSHyNem2K8h3LmhpCwd1FMe+1E07unzbL
	 tAzE+PpWzHQL/hgrqX4+LLIusS403bnVx0Zu2jS+gsjlSW7pgZrYxpkWTZM6OkkyLO
	 6MPuxtB0kJ/Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA8D7518B4;
	Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 13:04:37 +0100
Subject: [PATCH v3] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on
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
Message-Id: <20261209-apq8016-sbc-clk-count-fix-v3-1-5bd10ef1b827@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NzQ6CMBAGX8X07Jq2C4iefA/jgZZF6k+LLRAN4
 d1t8eSN42y+nZlYIG8osONmYp5GE4yzEXC7Ybqt7JXA1JGZ5LIQkh+g6l4lFwUEpUE/7qDdYHt
 ozBtyVAKzuqm1Klj87zzF8+I+X34cBnUj3SdhWrQm9M5/lvgo0m5NZxQgoMoRRaOorJU6dd71z
 u6exFJnlKtNMpoy4hVqLPeEf6Z5nr8ZiecmHgEAAA==
X-Change-ID: 20261209-apq8016-sbc-clk-count-fix-53b134dfdcb6
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Stephan Gerhold <stephan@gerhold.net>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796817877; l=2618;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=VDXycgCUbmC09haNYfAzT1h+kOqq9OcHQfxtg2nlHrE=;
 b=dTmWEPZXQUEcLJLSvj9sumFk/oDKZ//zXs9YUquK+i1BKIjqDmFB4/7uIEoRlM/nuuOQp/s0o
 1OKEUe5y4quBJMCXTJghowieX2gKvcz0zkJTLVgyqjb6N08zXshGY/q
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

msm8916_qdsp6_startup() incremented mi2s_clk_count[mi2s] before
calling snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However,
ASoC does not call ops->shutdown() when ops->startup() returns an
error: snd_soc_link_startup() only marks the substream as started on
success, and the rollback path in snd_soc_link_shutdown() returns
early when that mark is absent.

As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
at 1. Subsequent startup() calls then increment it to 2, hit the
"> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.

When mi2s_clk_count[mi2s] is non-zero, increment it and return early.
Otherwise, call snd_soc_dai_set_sysclk() and increment the counter only
after it succeeds, so a failed enable does not leak the count and a
later startup() can retry enabling the clock.

Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Changes in v3:
- Keep the early-return flow for already-enabled clocks (Konrad Dybcio)
- Add a blank line before return statements (Konrad Dybcio)
- Drop inappropriate Suggested-by tag (Konrad Dybcio)
- Link to v2: https://lore.kernel.org/r/20261209-apq8016-sbc-clk-count-fix-v2-1-4e0a3c387e3b@proton.me

Changes in v2:
- Move the mi2s_clk_count increment after snd_soc_dai_set_sysclk() succeeds instead of decrementing on failure (Konrad Dybcio)
- Link to v1: https://lore.kernel.org/r/20261209-apq8016-sbc-clk-count-fix-v1-1-a5331fbe8dbb@proton.me
---
 sound/soc/qcom/apq8016_sbc.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
index c12b699f9..44767fbae 100644
--- a/sound/soc/qcom/apq8016_sbc.c
+++ b/sound/soc/qcom/apq8016_sbc.c
@@ -202,13 +202,21 @@ static int msm8916_qdsp6_startup(struct snd_pcm_substream *substream)
 	if (mi2s < 0)
 		return mi2s;
 
-	if (++data->mi2s_clk_count[mi2s] > 1)
+	if (data->mi2s_clk_count[mi2s]) {
+		data->mi2s_clk_count[mi2s]++;
+
 		return 0;
+	}
 
 	ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK, MI2S_BCLK_RATE, 0);
-	if (ret)
+	if (ret) {
 		dev_err(card->dev, "Failed to enable LPAIF bit clk: %d\n", ret);
-	return ret;
+		return ret;
+	}
+
+	data->mi2s_clk_count[mi2s]++;
+
+	return 0;
 }
 
 static void msm8916_qdsp6_shutdown(struct snd_pcm_substream *substream)

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-apq8016-sbc-clk-count-fix-53b134dfdcb6

Best regards,
--  
Devon Openheim <devopenm@proton.me>


