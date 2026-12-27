Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374670;
	b=1gKCWY1sxIOfCD0dPCDQI4IBmrydhL4NasxZ8hU+ZlrG7m6+9hf9jygJb+OO1hmcKBSe
	 JJOo4tKL1y0H0EloChtrJk9U4DewWmWCb76/3jrcZnWJ34pOxtG3b396PW5pUS5Hj8E9y
	 owYAXFOwitBulIZvM5XM01Evy373z0g6EaKOS7nDPu8DkZqub1ZlFT+sIL0IvrfT33O7g
	 bmElbrbCr0d/laSZopdi61xjJxIKZgtir1HJqPUogeZBMYjWEVfCmWbAlrSTVXiuWMMM4
	 AtsnwhlD1XEwX+3gmSzepfFk+ccOphS4+L0HqeDheaLK91P1cqJgpeIS/+Y5vmzDE8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=jaLG8EaZc882Jjcxzn9fXUpGfAjSKPN3cJ0eat+5nVk=;
	b=UjNSn6wio6HVh89ZJEYIxWbFYuB2pKv5dfuCQ9r7TAQTOr6QTFTs1v3N4pecOpITTQxi
	 Mj+++l9DIW+5O1aphswSrRberQM7cQB54+/m8UlRanTh2c1YUpA/QUU6BGZD/nVe4YvZX
	 VLTHYX9UQ+cAQYDbjfcqBHdwI0Vs1591+/QGJhUG2P/qDCy5LYlgBL/UxCUiuBB3bO3CW
	 ZFXhcQM0xC2n9Cc8sLkkbJflNZx9OleUJu/IYtlPKk5Df6rP4fcZb/USjxKOZXYDXUa6+
	 ZFltbaY9vqB8Yl/QRcHT0+B6j+KjKstvw5YqclO3xIxdCJ0iANKV3KQIo6RbTs9OF7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adinetech.com;
	spf=pass smtp.mailfrom=adinetech.com;
	dkim=pass header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=UMWAUJED;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117B1606A31A;
	Sun, 27 Dec 2026 12:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adinetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adinetech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=UMWAUJED
ARC-Seal: i=1; a=rsa-sha256; t=1798374635; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=J0AGJQuKaYSf3VJIKj95W7i1E01XUTq72Bnm0OXX6wJp7mocZXHWHxKjmGT/hnvbahnA/MY+s+nX6GpVtrG3/by0j/9RcObttBV+CZyOEgCE3rQMsph/T1GeXDzLFcQJ+nniFAW4sImzL/Yow7bTrx4fdYfmF5ln9A5Q1ihow8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798374635; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=jaLG8EaZc882Jjcxzn9fXUpGfAjSKPN3cJ0eat+5nVk=; 
	b=KqR5Q7E++qhFW/sLKkGAiYL1I5nj5E1ARfCOOPefwvUhZ7tW8wejpb7S8vI2wgIdSrCPCttqZ0t7OlzezsiW+JgMplyAH0VIyPKAOPVUKLNw3xHuneGbbBeqHNF4IjSHZXcT7SFiTIRGJaOyuyjHvYoh9Io5Qzyj2ZG/1wqVA9w=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=adinetech.com;
	spf=pass  smtp.mailfrom=hello@adinetech.com;
	dmarc=pass header.from=<hello@adinetech.com>
DKIM-Signature: a=rsa-sha256; b=UMWAUJEDb6L0JIs43pMEpsyjeXh6/lfWfUL6cmgdsxkgf0NrUDDjiMW2qLurk3b7FfvpcM6IPYIgWFYdX89c4tJWEL63U4PFRwZmlo0DjWxKrwe4XqGa0wPRBa5ZWM3UmYNGlY1iZjXOOGZPKhQViwa9+fqs+tk9pLS2XIAoDH4=; c=relaxed/relaxed; s=zmail; d=adinetech.com; v=1; bh=jaLG8EaZc882Jjcxzn9fXUpGfAjSKPN3cJ0eat+5nVk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798374634340667.8642301744972;
	Sun, 27 Dec 2026 18:00:34 +0530 (IST)
From: Adine Vikash <hello@adinetech.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adine Vikash <hello@adinetech.com>
Subject: [PATCH] ASoC: soc-dai: check dai->driver->ops in snd_soc_dai_{set,get}_stream()
Date: Sun, 27 Dec 2026 18:00:32 +0530
Message-ID: <20261227123032.68276-1-hello@adinetech.com>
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
that does not define ops (for example aw88261).

Check dai->driver->ops in both helpers, matching the rest of soc-dai.c.

Fixes: 479914ed779d ("ASoC: soc-dai: don't overwide dai->driver->ops")
Signed-off-by: Adine Vikash <hello@adinetech.com>
---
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

