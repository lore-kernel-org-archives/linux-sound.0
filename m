Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717390;
	b=k/kEz0uvQK6BED5HkIo5YLdAbx8BOisqvdx/aZjiiOwjNaU+ekOH12eU40FqON1UXtqx
	 GnfzrDgGf3z81h21NMK5DM3nAsAA5JPX0fRM67lAjkakpbibyi3rZ/MzlGXEJApq9EzOE
	 JkGvFhk07dXRMUPyatZheFql6F6jcKLcQYseWxRifrJ4RzsjotzYUZZWG4Sr1TD1ic+aa
	 waJlKP808XJ1wkNbuSp9e0NyAQDIJPDddjhBv0FajWrUf2xAc73W2HkiNbIlvfaqdvM05
	 N7lQtwJ7AeF+fK4PZ4vqHuOSB2weqWdmORXVJKHoza7hNTLAsW9j6gNk2VHx7J+Sotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717390;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=QN/AwCKKHwqWT9cKS3D1qA84qaTs9K/ESA3FPRNRU7g=;
	b=Q/ZiU6XQR1V7aB79GsFpHa45mowLxEYz8lAh4wt5+H4XWjAYMn36uGCafpGDq/coQP5H
	 BDP1R9DSBmBRrdAF7/tgxzWUMhMUpwlGeOUwJTDhDykQrVPhD3tf+3w5qR9rtwMdPV7vE
	 JkKqBpY9GdhK0QPIdAGM0FToizg5zd+tn1CBzOIi0qJb6Q4bhKfIWtx380v0mittE3EEq
	 KNlEFDXzE57hOfLxCABw82VouE84K6umAdBLmUdstpDvWZh3J7/0w8mQhVGB/6qfr1VD7
	 oo0y5VZUwyx77BOpq0wqFMSOFoJw7n8oV5V3lODjKmW52ExNJaNfvcl4cFTUAeJsrOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=f+7U5ctr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IHQth0ti;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KZWP4VbO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f1VYFYTZ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD27606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=f+7U5ctr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IHQth0ti;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KZWP4VbO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f1VYFYTZ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EEBCA33A74;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QN/AwCKKHwqWT9cKS3D1qA84qaTs9K/ESA3FPRNRU7g=;
	b=f+7U5ctrxbDGa8dt4wPC3YZKXLVr2zAWzioGwxsJrmO+XsgTEH8PNeTY9FYwoLGqoCi+0R
	IKPrFa/x/Apu0lHNxdYNMwMiqPtrk45RU+ruEMzHJr1kNk4xb/WMFZBec8+1/AbvLuMLiT
	sq0Md9XnWdEdLbYY1EwbFQ2vvc9tXRo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QN/AwCKKHwqWT9cKS3D1qA84qaTs9K/ESA3FPRNRU7g=;
	b=IHQth0tiC1K2mt0diuwQ/YyVmYICtPPZnDwlkE+SIGB9ttYfHb0qCbDO/rqrXy6SfyYFgx
	+k5tHqlELBEVfwAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QN/AwCKKHwqWT9cKS3D1qA84qaTs9K/ESA3FPRNRU7g=;
	b=KZWP4VbOaitqOs7fMALjG0NOdyGaK9aV09YIfLpJ9xqqtyhm+Jg0U9MxL11uWUKL73I+iQ
	Bx8VpTu3siARlcPwuBUew/JuXTVMeQchWN2dnYRuGT4IgLVTkOdVtlaojyKoUjo3SpjZJQ
	wGTH/Cuff+QIpCzVPSKOW8h400zgl+k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QN/AwCKKHwqWT9cKS3D1qA84qaTs9K/ESA3FPRNRU7g=;
	b=f1VYFYTZQPHjYhr4VSOm4kDMlHGNxKnzGBbj8IrQXwObw9szxgodaNbaTXq9JGyjN3Abcm
	JDMiXyc5rnHGwnCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 71E23139E2;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:46 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 04/10] ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
Date: Tue,  8 Dec 2026 09:09:31 +0100
Message-ID: <20261208080939.2483722-5-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208080939.2483722-1-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

For a small code refactoring for optimizations, move a sanity check of
vm_pgoff to the earlier stage of snd_pcm_oss_mmap() so that it can be
done quickly before the locking.

Also, move VM_READ flag just before snd_pcm_mmap_data() call, as this
workaround is needed only at that point.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 6d23998a86d5..d52b45d63434 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2916,6 +2916,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 #ifdef OSS_DEBUG
 	pr_debug("pcm_oss: mmap begin\n");
 #endif
+	if (area->vm_pgoff != 0)
+		return -EINVAL;
+
 	pcm_oss_file = file->private_data;
 	switch ((area->vm_flags & (VM_READ | VM_WRITE))) {
 	case VM_READ | VM_WRITE:
@@ -2932,9 +2935,6 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	default:
 		return -EINVAL;
 	}
-	/* set VM_READ access as well to fix memset() routines that do
-	   reads before writes (to improve performance) */
-	vm_flags_set(area, VM_READ);
 	if (substream == NULL)
 		return -ENXIO;
 	runtime = substream->runtime;
@@ -2974,10 +2974,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	}
 #endif
 
-	if (area->vm_pgoff != 0) {
-		err = -EINVAL;
-		goto unlock;
-	}
+	/* set VM_READ access as well to fix memset() routines that do
+	   reads before writes (to improve performance) */
+	vm_flags_set(area, VM_READ);
 
 	err = snd_pcm_mmap_data(substream, file, area);
 	if (err < 0)
-- 
2.53.0

