Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798375457;
	b=RuWTmWlpAC6WYGxeklItuNY9l7O9fYmD3hNyW8PoRzc/igKJP1UCytwCiLxZp025O4Jf
	 rrRROxwNwCGGZfiWB4pybcTum7ekgJIbvZIE9/zBryMJN6L9pC+yfcDZoTf0DM8iIS3eM
	 d3cMb/SZGNef3+lfu1niYiXZy9gJt2xl+I9SsO2i3+8yD3j6VpFGI8oSgyqEGg2Rwi2TC
	 rfaZeM1ZiJ9cNdiNSNixTblKqwLu5Vtnr+CwWXW7hGkOK7Pov9Td1953iw3AWMTPXRXuy
	 YVg5UG0d3pfr+MttKahHD+VevlT/mdeb8sqfFyGPFHJU203UnH2jQgRrodHZTlZng8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375457;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=1Q/mP79kXOoPys8PnxznW/hTe0t7oQIBMvCBzi7L1pw=;
	b=T5w860SuxeFQnvgAkhi/VWGELm6szepOGDTECiaCvEfoCPxB1ki7zJ9ThQycMtntd0A1
	 fWiQsGbwCoLp8sE16Tqgr8X7YEmkmjrgou04Itb6POaLSZnCB9Qv6oTDdy0ylL9Mvvv8r
	 v3MpsEshHSMoa5by3Nkvxym7B/MTe8sOV8nijFya+x5R0pOMj/KiyGqPa0tRjui+sK2CZ
	 Q5qmeqBDU4vkT7HeFW+eDIeNaMY9WouFpKN7B3kZBzwURO848LHCh9+gB81a2FR/E3n8v
	 hVOruPG5Qi4jOX9CdTnMRWEFBA9lphM2cga9tMfXj6h46LBHA8bQb5ffaVfYcGhieKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adinetech.com;
	spf=pass smtp.mailfrom=adinetech.com;
	dkim=pass header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=mdDL9kqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978DD606A31A;
	Sun, 27 Dec 2026 12:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adinetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adinetech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=mdDL9kqW
ARC-Seal: i=1; a=rsa-sha256; t=1798375436; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=PAXK/FYTETLA+q8AnhFVUSKO0gyjBJZrvQgxT7+3yToRzVlyCAKg7w8Q4nlWV+5c2jSAcPRMd5GpX0ENCgcV2L5fVJfO3sVc2mYmNQe9y1zHqsCjLm8TBxPPM5cdOcz3UspqtBuZZeAD+68gRGbql3087BJAzvYuMfTkfHTskXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798375436; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1Q/mP79kXOoPys8PnxznW/hTe0t7oQIBMvCBzi7L1pw=; 
	b=NK/nowJh6cBq/9pihTcNkmFlVxaXrCTJDPZYmXRI0WqLmrNpoe+PxR+kjeZ2syj7vrmqgMMTDlbzJWxU1naBRWfvcnlzFHv0q524rnokYzEGyobrwk5dXiJNYPC2Nqqn60RhyHU8oJDDm1CHc8pI8boo3je1DWSe2O2sHVunnQ8=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=adinetech.com;
	spf=pass  smtp.mailfrom=hello@adinetech.com;
	dmarc=pass header.from=<hello@adinetech.com>
DKIM-Signature: a=rsa-sha256; b=mdDL9kqWsBvsU6cMMLv0EsJy3k1zu1mvQH4lWPG+2YlMUmIr4Qn/tge6wDKqbTihq3m/akqokVmm6fbkGKsDL1m7QJ9FT7ZP5wT/Usp5dw4ujYT+DOdbzxdVnHEl2Kddcc35PVhbYeau/L73Kp7jQqX7GntGPnXDe0bnOWDpToM=; c=relaxed/relaxed; s=zmail; d=adinetech.com; v=1; bh=1Q/mP79kXOoPys8PnxznW/hTe0t7oQIBMvCBzi7L1pw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798375435130332.4377680228223;
	Sun, 27 Dec 2026 18:13:55 +0530 (IST)
From: Adine Vikash <hello@adinetech.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adine Vikash <hello@adinetech.com>
Subject: [PATCH v2] ASoC: soc-dai: check dai->driver->ops in snd_soc_dai_{set,get}_stream()
Date: Sun, 27 Dec 2026 18:13:53 +0530
Message-ID: <20261227124353.69535-1-hello@adinetech.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Commit 479914ed779d ("ASoC: soc-dai: don't overwide dai->driver->ops")
removed null_dai_ops so dai->driver->ops may be NULL, relying on the
framework to check dai->driver->ops before dereferencing any DAI
callback.

snd_soc_dai_set_stream() and snd_soc_dai_get_stream() (later moved to
sound/soc/soc-dai.c in commit d9ed2b5a7b2a ("ASoC: soc-dai: move
snd_soc_dai_{set/get}_stream() to soc-dai.c")) were missed and still
dereference dai->driver->ops unconditionally.

This triggers a NULL pointer dereference when a machine driver (such as
qcom_snd_sdw_startup()) calls snd_soc_dai_set_stream() on a codec DAI
that does not define ops (for example aw88395).

Check dai->driver->ops in both helpers, matching the rest of soc-dai.c.

Fixes: 479914ed779d ("ASoC: soc-dai: don't overwide dai->driver->ops")
Signed-off-by: Adine Vikash <hello@adinetech.com>
---
Changes in v2:
- Update the commit message example from aw88261 to aw88395, since
  aw88261 now defines aw88261_dai_ops on mainline.
- Link to v1: https://lore.kernel.org/linux-sound/20261227123032.68276-1-hello@adinetech.com/

 sound/soc/soc-dai.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 412e9f1..761cec2 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -1179,7 +1179,7 @@ EXPORT_SYMBOL_GPL(snd_soc_dai_stream_active);
  */
 int snd_soc_dai_set_stream(struct snd_soc_dai *dai, void *stream, int direction)
 {
-	if (dai->driver->ops->set_stream)
+	if (dai->driver->ops && dai->driver->ops->set_stream)
 		return dai->driver->ops->set_stream(dai, stream, direction);
 	else
 		return -ENOTSUPP;
@@ -1199,7 +1199,7 @@ EXPORT_SYMBOL_GPL(snd_soc_dai_set_stream);
  */
 void *snd_soc_dai_get_stream(struct snd_soc_dai *dai, int direction)
 {
-	if (dai->driver->ops->get_stream)
+	if (dai->driver->ops && dai->driver->ops->get_stream)
 		return dai->driver->ops->get_stream(dai, direction);
 	else
 		return ERR_PTR(-ENOTSUPP);
-- 
2.50.1 (Apple Git-155)

