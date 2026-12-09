Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811883;
	b=T6S87BbD88EGh2Y6wwR2mD4OhfHJlREzkoPypadnCCbVnR+NY8VWvBotzBYru+WI6dCJ
	 h5k0ll7TwuWijAegRabCjSBpid/0/uP3RZwuOFc4BewEMyd4Jw2TKVm8naOdA1LXbTrIO
	 SIYG8JqsqjnDb2ZSnHvv0Q5lx204XftDmDQqvFtJQ66c7TWSus9kpB1sXyxLQOr1ODLb9
	 ObjBT3ek3yz6VRV4Xi4KDQmVcu1gxayi4iXOxViJ0e3uDSO6PFjT2urz00mOfBnujIHfb
	 zj4n4emuYvr44dN8IB8woa5osmUV7JblUhVhcP8hgN9ru2XZta5PqkZ7yIU/XEnFqsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811883;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ojrLIFuJEsUiprMQJgEjrsou8cH0s6QgdRZWzbWiG3c=;
	b=AfckLQ+IRehbXQOGQze7QAgDgk507r+QrCeLqcyf+sHsHFYBxRV7nYVpYAhXLvG5IxM4
	 u9iMrPuN1ggsJ1M/G94oFA35DQwwAMP8eigVmi3VHMJ61G2JyiGtW8i+XLTDziTSl/uku
	 h+uTQeu9N7FuPDH2pto2jzUu9x3nOHOEbsLGCOsglN9T2x9mpU62CSu+rZono5OoT1rGe
	 XT7MgteZSnUmwfi+rAZknR5gePploeDl6NJma0l09aUPHlXRwwPVCRYeAxPIEkJ36H6T8
	 33OEfACpUIXp4q1xKDvvHIGxDdPcDhV7iX8kqMzmFGE62O0Qv3Z10P1GD4NFRNQeeyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yfp8+ily;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAE8606A334;
	Wed,  9 Dec 2026 10:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yfp8+ily
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796811882;
	b=gN6WrhVrTI7E2F/I2SdGgeVoznf+lIEOCR5PjAJ/bWAotFsFJH4gz3QPvTc/LyxSRks1
	 X/E6fSbNTs4Ndcf3BybnFmgcAfbl8u+lCfc4CQYqQjQnPaBTkaAQf00TcMZdlbM01NSFf
	 prG3qpzgLWdlPRouBvg9WMHfKppCnHswq6mkGvgFmAnEi5qOiI91trqwZcOU/0kwiS32F
	 vPQ3QUCKIpQHsI93xUaOn6cNRi2uNkfjT/EDTgsdQUdEhIsTJCAcN5tHIhfDY0URt4UTm
	 MVcw/Bq/+SPWFRLAfWZBq/5UCf5ukBlEHflX9fcgV6u8eI3VkUiMSksUhUqJJBzbB3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796811882;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ojrLIFuJEsUiprMQJgEjrsou8cH0s6QgdRZWzbWiG3c=;
	b=DrIQJ1/SfHLZ209KDB9BUz918cyHwHuDWnB2n2+prwl26wCXsfQ66cP3mS9M+QnmZdc+
	 hf06wUU6qyED/jCEJblN/qZVbm36EDUy9eokQKETbSiu30TZ7ka3MD4IQmOo1l3rD3e04
	 zjKv+4QyiMVjSgFrti4b9EdY0p3UoBx2RqN+vvO/POTCwKTKJDPUpcu09Ivq+HtpHGNAh
	 dE1S0YTp8TzB3T/57PDbI9C2nVXfywheB1bBpDnL9+EfSPw9gdbkus+Xka7Ec2i11S9nl
	 oqHjIHHn0q60Ei1TkXgTF2NViNEUYcavpS54YGdrDAW7qIP0rfmLzadfAymtzzdAvtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 564CF1F00936;
	Wed,  9 Dec 2026 10:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811882;
	bh=ojrLIFuJEsUiprMQJgEjrsou8cH0s6QgdRZWzbWiG3c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Yfp8+ilyhLELuDepaq/t3W5rSJhJb610x+1evzf4TpNb1cygW0qf2aBtVlEzUFoLD
	 ogS7huZ1cHxaB5wSPHGNuPqfU/3/X+gtvyWpHqgDONn12WjtVILdlQZf5b0CghWU3P
	 4SoKraTFlibHKn4eKymFM3DS54BNxuFFVSEirUTk0BPXOkvPGZYcfoAVu/6F4mGWYE
	 twyHsDqP0b9X8ccGKRzVc2Gbbi6/tPMzUsag4ecCQNGum0Wr/b8Np2YBgjksYS24ea
	 fjNKwTFuTDTDzDw1PSq7Ne0ZkmDihyS3uxOcu9TYvweIzqFoQoOdh9kosMwnwg+0g4
	 8+9CWbjTgBVoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9DC95182E;
	Wed,  9 Dec 2026 10:24:41 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 11:24:38 +0100
Subject: [PATCH v2] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on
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
Message-Id: <20261209-apq8016-sbc-clk-count-fix-v2-1-4e0a3c387e3b@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBSEr0Le2mdoKwRdeQ/DgrYPqT9tbQvRE
 O5uwQu4/CYz880QKRiKcCpmCDSZaJzNwHcFqKGzV0KjMwMvec14ecTOv5qS1RilQvW4o3KjTdi
 bN1ZCMnHQvVayhrz3gXK8fV/aH8dR3kil9XBtDCYmFz6bfGJr7x/PxJBhVwnBekmNlvLsg0vO7
 p8E7bIsX/DUMGPUAAAA
X-Change-ID: 20261209-apq8016-sbc-clk-count-fix-53b134dfdcb6
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Stephan Gerhold <stephan@gerhold.net>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796811880; l=2456;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=LSzQ3bIFOdrLBCW58k7sF4C5+bUIkTbdkH7LkHc3SiA=;
 b=xIP8a/5Ws0GRIrRAEMofKnt2qnO7vpbY6EbYBnMsrAsnxSM/Hzd8USfd2mqjSCz26SDHUdId2
 FVv+Swd3fljCe9ix8K19BAPeA0NmoTZX7JwFhKtshctoGWjZVsHNVh/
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

Only call snd_soc_dai_set_sysclk() when mi2s_clk_count[mi2s] == 0 and
increment the counter only after it succeeds, so a failed enable does
not leak the count and a later startup() can retry enabling the clock.

Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Changes in v2:
- Move the mi2s_clk_count increment after snd_soc_dai_set_sysclk() succeeds instead of decrementing on failure (Konrad Dybcio)
- Link to v1: https://lore.kernel.org/r/20261209-apq8016-sbc-clk-count-fix-v1-1-a5331fbe8dbb@proton.me
---
 sound/soc/qcom/apq8016_sbc.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
index c12b699f9..c9e01e821 100644
--- a/sound/soc/qcom/apq8016_sbc.c
+++ b/sound/soc/qcom/apq8016_sbc.c
@@ -202,13 +202,18 @@ static int msm8916_qdsp6_startup(struct snd_pcm_substream *substream)
 	if (mi2s < 0)
 		return mi2s;
 
-	if (++data->mi2s_clk_count[mi2s] > 1)
-		return 0;
+	if (data->mi2s_clk_count[mi2s] == 0) {
+		ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK,
+					     MI2S_BCLK_RATE, 0);
+		if (ret) {
+			dev_err(card->dev,
+				"Failed to enable LPAIF bit clk: %d\n", ret);
+			return ret;
+		}
+	}
 
-	ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK, MI2S_BCLK_RATE, 0);
-	if (ret)
-		dev_err(card->dev, "Failed to enable LPAIF bit clk: %d\n", ret);
-	return ret;
+	data->mi2s_clk_count[mi2s]++;
+	return 0;
 }
 
 static void msm8916_qdsp6_shutdown(struct snd_pcm_substream *substream)

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-apq8016-sbc-clk-count-fix-53b134dfdcb6

Best regards,
--  
Devon Openheim <devopenm@proton.me>


