Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064101;
	b=20ua5hEZM6eGAZwOcWAS+RD73A6MXF1zNBHVYaZ8jwcC7pz5vBqaXitYGPuPFy+hY9lI
	 s8e7bQwVShecbV363rPrTWM8UKRqTm9o1wIy5afPLssRTdW5YSmh5+BuU1S0/NE9cxkKW
	 VQvdLmrltR/4ysanUb6FinrhHvN56zxgCm5jhFACmAwPJ17aqEOtjTUcYx1tu0qLPbZ6A
	 qiUQZmWVoL4PYrXzR6cWp+rnlPbIFHsT+4tmPmuy0tjBv2QjqthKu1fmam0GMhNTv1GFm
	 a744jU6EC0Wfibr970LyRS/UImu9zxB1e0OGqwuMfrOayTpG9GnNfho7+7nWIP+RXKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064101;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=Q5VnP6BOSItfP/us081GIDFSrlXZTqbf4TIifNBhwDM=;
	b=Sc/+Pn/ZIXyucDJekEwBrHX7om/WNEgjCEGS1G+GqvtDqVj8G/nRiKmhzBJ4mtFkfP71
	 nGhzponQA73coP0aeQ8gxJFzC8D40WjwJ73QZ/XL2Q7nnshccSm5W14JlH/xDUVSBYUpz
	 y+81d/3UtXW1Zt59nUYHJp5EOLAWY5b2zTKAbqt+x6n6XefYQjNsBK0/fV6UPtCIV2dc5
	 AX9fYDDUit8DIANM05NKZf8Ldpw7X561CpcDoMQZBsWXsGE7SkmwWFcUdDRMCMvMBwpth
	 PVVbYEet4rhb9gOveqHoOCjw83ZzvHARdKKd8zBZHwnAXQnSeZ9R8YU2pvA50/SXK2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VOgpeuOW;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B50D606A320;
	Mon, 30 Nov 2026 18:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B50D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VOgpeuOW
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jdXt81xDszMlm5;
	Mon, 30 Nov 2026 19:41:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796064096;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Q5VnP6BOSItfP/us081GIDFSrlXZTqbf4TIifNBhwDM=;
	b=VOgpeuOWeO9bO/raX0m5g6512tn+bA1ijd7dawefFVcRcfcpTwUweZATRoYYVK6ozKXXXO
	1HU3r+1TaO/ZkLJbkpbaejA2sT+0i1035GVOe+qSzcYOT6DjHLiUpgHHHYBBw7bk3uCPK4
	wE35AeBDhmW1/oT7aZa1JlNvtBpxXMjZtBcarLQog7URuwxov3HBbeLl4q4C0kxUNQj6cL
	v/7pcRuIfx97D8+oKzqz5OrYq5CI0baM5gv7qubXK598c1NVWoyEVSxDD7aHKhMW6Uepzc
	3470l0FFvNTS5EdnPQ6OAywqIasnWyFhiiNkqcGQ+ezn5KgddtGAG55+zxFr0Q==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: fsl_aud2htx: Fix kernel-doc
Date: Mon, 30 Nov 2026 19:41:24 +0100
Message-ID: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-ID: 37376e412edc07f2eba
X-MBO-RS-META: ed8u3wu4w7rhnyyy78et1tjsu7yeu5rr

Add 'struct' to kernel-doc, fixing:
  $ ./scripts/kernel-doc --none sound/soc/fsl/fsl_aud2htx.h
  Warning: sound/soc/fsl/fsl_aud2htx.h:58 cannot understand function prototype: 'struct fsl_aud2htx'

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 sound/soc/fsl/fsl_aud2htx.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_aud2htx.h b/sound/soc/fsl/fsl_aud2htx.h
index cf292e3ccc..51e48ae603 100644
--- a/sound/soc/fsl/fsl_aud2htx.h
+++ b/sound/soc/fsl/fsl_aud2htx.h
@@ -48,7 +48,7 @@
 #define AUD2HTX_MAXBURST         0x10
 
 /**
- * fsl_aud2htx: AUD2HTX private data
+ * struct fsl_aud2htx: AUD2HTX private data
  *
  * @pdev: platform device pointer
  * @regmap: regmap handler
-- 
2.56.0

