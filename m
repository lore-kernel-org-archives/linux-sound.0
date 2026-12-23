Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987428;
	b=2JwAb9cWMbo1OIUvqpdqm9Xv7vVvZPPbdY0vD3d3RG4Jr51J0/5QpSKM7VtirbISto/W
	 m+x8Lh4CLK5Stnw0Kme4SXWe6Rd9mpD7NAqwCoAiIHRX/bS9EwneIxwvkeR9jBXx1+BOU
	 P7YiGTRLu7p3LCgjeQjxP0cfK94MHDHceiokWvgeVtNMAQSinSiau9xUccnd+0d/BWxgU
	 whMzgfPPfixE1c1G4QDwaxEZMy/x+X84ASOkIt3WCPOTmNkBq/k/5SacRZv1UOU1XCvry
	 8yTr2+yRYw0AoSoZUunMBuur1hp+qQAd07e54js0vbblbwoOg6vzUJZhxKL/GcyBCpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987428;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRJPEr95N44n4SRrGXSclrGx4WCOjn7g6WVeyucGGz0=;
	b=sLzHeRCyu8+Jg9SIKqRhY6cNN6+Ezd68wKjtR8KG9LJ1VCkFeDXKQY/Atn04o90lwEzH
	 OY5/z5JYMnDou24wsiKRKUAy0EZwycpgDgJkbQGmfpn5siZ96th2pqc2mq61jChn0LtD/
	 f/qrsCbvAYB4ko4UfE63I7SGGXYi4rP/vJN4h+PxyC+ihciy3E1R2VNyckm1RHVVtmBub
	 oYJWhHjXyXImEaDpZwcNnajqyjcXQAOTYiAMktzpIoMXZDa2ua8qfBn5jphz86MVb+E+g
	 i3TRFM3ahc41xSSClQt1yrc3wCzIsrof169/+UN9OzABAV/J9BwA2CGOok50oF67wAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmgEUJk1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EF6606A333
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 00:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmgEUJk1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797987427;
	b=IlEJJEbpIfIyHImAlbaItBNNKyS/sIdIWZG6DQXOWznTsiCFq27ImZj9dS7bqbR5W62T
	 8mhEo2Z2rRfQwtkkYF3X93CDU+/3IzPwOUNi/H7SB7d+qqvFaxv05dBuDDPHPULOnWiwi
	 hDe7GmTXZqGwCeJUE7CftnsR6FmaxVaP35gOyxoyuN6jaTSYlR3ksT84+C9dhFCNdvduf
	 Kz+1oNFMRlOXCNnyLoFS0YtJL0Tfl5X9Ixen7oMN4OK9zgDuqEESeJGcEJvkkPioKNykm
	 Es4KR/rhReea26Cg5RcvOkJMFdZ7pT5CmQznR9DZNUznS+SRLiXdouH80cRdqjlDIRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797987427;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRJPEr95N44n4SRrGXSclrGx4WCOjn7g6WVeyucGGz0=;
	b=lzifJKHEYucm+pEmm5sNJyf8pG48h3evkZwZUpfGzmKqcarkQEu0v1E5UlrPJl1LM8vg
	 RbWuA34Ymdodbnmepi93cFhAnLLrErDCfoOaye194nCEPv35/woaByDFF+Kdjsku3ntRK
	 9p3gLwtxDJSJp19Cw+F51TIv2Fge2NtnMnRIE6Y91xqhmdQtOHHK2UaE2bHO15cTDbMKG
	 EiwZiP/58OxKaB08OZxDSuJ9WjZwd0axlJDsoCGNd2lCBPIPjzv61hW6k20VTiHzHtS2A
	 a7EN//nNRBX1LDkq6TcXqNbuqx+KFKziVGlZk83XxuQ2xmm+2pk336QiLBDD4z8TyjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FAF81F000DA;
	Wed, 23 Dec 2026 00:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987427;
	bh=vRJPEr95N44n4SRrGXSclrGx4WCOjn7g6WVeyucGGz0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TmgEUJk1lXzMDXFcVRdmCiYrSAU7zzOKBTIOXOLVQdg/hSTzZprnLm2L8xXJDTEYT
	 JbR9UmSNIUG7PP6iq7gcbzKfa7urRbhHf2Bcf+J9NhHcliow4o/cpMA2gb9RtkzQd8
	 KLAyj79YODByueaYQE4NQVzlxwXyqdOaMrVhh30PYIKpPL5YV6GMuWCh6N9Uy5u8FP
	 g72qnJznN3eKqL7RreBIVBGEVMXz80pit2MhgmtyRbyQxHbmUJGvWMHQs9JwiUyJCC
	 oMaNgQnCB/9TikGVjjEVAJYPiWNX9Lqf+Ri+mwMADi1MKlnPkjb6w+HMcYh1Oy+/n2
	 /3zlGvnJG0IWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B585356C99;
	Wed, 23 Dec 2026 00:57:06 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 22 Dec 2026 18:57:07 -0600
Subject: [PATCH] ASoC: wm5100: Fix FLL2 register base in wm5100_set_fll()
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
Message-Id: <20261222-kbug-l2501r-v1-1-10db5adb7950@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAGIcK2sC/yXMTQ5AMBBA4as0s9ZEJ37CVcSiZcogSItIxN0Vy
 2/x3gWeHJOHUlzg6GDPyxygIgFNr+eOJLfBgDFmChHlaPZOTpjGyklKlC1MlpLOEUKxOrJ8fre
 q/u13M1CzvQu47wfA5ojHbwAAAA==
X-Change-ID: 20261222-kbug-l2501r-e41f9b65ea72
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797987426; l=1471;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=wCryMhqXJ+c7Ecf2W9GID2YaPZK7zeZtRuAO155FNDQ=;
 b=QUtOqIyT/+O23/DBIttEANsCfmJ+aCLelO5GqVj4rXVn/Rzbh5fWuo13/3IxZbh/Rvvhmnphn
 5QiIt4rQK+cDngbWoK7Wv5tGLRD5bhOfhA2ZZ06L7OxkoHfQDn2ISM2
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

wm5100_set_fll() addresses the FLL registers as base + N, with base + 1
being FLLn_CONTROL_1. FLL2 sets base from WM5100_FLL2_CONTROL_2 instead
of WM5100_FLL2_CONTROL_1, so every FLL2 write lands one register too
high and FLL2 is never enabled. Use WM5100_FLL2_CONTROL_1 - 1 as FLL1
does.

Found by a static analysis tool.

Fixes: 6d4baf084f4d ("ASoC: Add WM5100 driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  sound/soc/codecs/wm5100.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 sound/soc/codecs/wm5100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wm5100.c b/sound/soc/codecs/wm5100.c
index 05e3f8a6bf99..a6bca6ccf47c 100644
--- a/sound/soc/codecs/wm5100.c
+++ b/sound/soc/codecs/wm5100.c
@@ -1782,7 +1782,7 @@ static int wm5100_set_fll(struct snd_soc_component *component, int fll_id, int s
 		break;
 	case WM5100_FLL2:
 		fll = &wm5100->fll[1];
-		base = WM5100_FLL2_CONTROL_2 - 1;
+		base = WM5100_FLL2_CONTROL_1 - 1;
 		lock = WM5100_FLL2_LOCK_STS;
 		break;
 	default:

---
base-commit: 13ad872349939d516e1ffd3d7d81ff7fb6b9b91e
change-id: 20261222-kbug-l2501r-e41f9b65ea72

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


