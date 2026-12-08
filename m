Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=F2MfdfaRi23CEIqD0EgG+8vSbp0+ctgCcv11K4FocWi+pKNETEh/vNLSeXcxe7KGCInp
	 fokb1dkG8Z620NH18wuyM9VWSpBpZbUvVinMbj/SP1G4pE0Iccqn6SOCFue4vyAywPe6w
	 TuLt1JYuNh8tsZme2U0sUHKNf3k6AI2hkvCTRzJ+Nh9uhrOe9EwhM4HscKYhCOM06Yl9E
	 R3wuHmZhRi7LmteJE57knG7xtpilr8WEPcEwJ+p2BZ/22BSMFCo1RYSWsOPpoOKz0CVy0
	 Rnu7LgSw/4WoPAArjYWyEM0MbZvrivs67lOrOvGZMf8eWF2/St3sHRIlIKeOSXqwkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=LJGvBGoT2QxZaPQQMW49pfi9WsQDTR2YKYuOov/K6qA=;
	b=my+AvKa7grJTmBfKImy9qwtyTz50x3FNrFT2CIaR775w7iUXqWnU9bBRQW53MreHlTZr
	 avPE14v6nSGFicPX7rCHYj1bysFxuhsW8cd1ERe0Dw19UvW9Sc5f/YSl1ka6rQxuiDler
	 r3SFOMeuhBklAZPyhq6EWIbFmggacFcrw0ErxmGVzR8MmyggkaENMPvXmVEsDjF0sTh2c
	 tpV4sluVwMdswLAWFtx6+m8wWbutVcelipSpcxP8slSGGN/jDfLPYzhMLYPj4XaOn04SU
	 4DLB9EhfqOVar7spOSZlc7jO0bkQRXD1oYWb+k9uu2NcFSOmf/+jUvPkhzXuEFUgHvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="ynj/Lfrp";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sSI28idx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="ynj/Lfrp";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sSI28idx;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97524606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97524606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ynj/Lfrp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sSI28idx;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ynj/Lfrp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sSI28idx
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1595720051;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LJGvBGoT2QxZaPQQMW49pfi9WsQDTR2YKYuOov/K6qA=;
	b=ynj/LfrpOsmY83neZlr6mZhtZSnO6RGLLpIu9pRC3plEmh/TY8BKDF+BjEm2nsYrsEnKH5
	XcRDK8AWB2m+DKwKXq91Pf9K8kiL+E31cOSm1keitLFYot97QG2lKOjr7WkhIKvzIzIOjz
	7M2EbV8XGweNetcByvjG7xhcEMGChUA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LJGvBGoT2QxZaPQQMW49pfi9WsQDTR2YKYuOov/K6qA=;
	b=sSI28idx2lYoywHsIkvI2OisY+DH1c1lF4LEvvWO4AZ9CjnRDUBZcZVPol8rO8TltBpbXp
	mb54SgTg0CQOm+DQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="ynj/Lfrp";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=sSI28idx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LJGvBGoT2QxZaPQQMW49pfi9WsQDTR2YKYuOov/K6qA=;
	b=ynj/LfrpOsmY83neZlr6mZhtZSnO6RGLLpIu9pRC3plEmh/TY8BKDF+BjEm2nsYrsEnKH5
	XcRDK8AWB2m+DKwKXq91Pf9K8kiL+E31cOSm1keitLFYot97QG2lKOjr7WkhIKvzIzIOjz
	7M2EbV8XGweNetcByvjG7xhcEMGChUA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LJGvBGoT2QxZaPQQMW49pfi9WsQDTR2YKYuOov/K6qA=;
	b=sSI28idx2lYoywHsIkvI2OisY+DH1c1lF4LEvvWO4AZ9CjnRDUBZcZVPol8rO8TltBpbXp
	mb54SgTg0CQOm+DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C24F713A01;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T6
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 05/11] ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
Date: Tue,  8 Dec 2026 15:21:46 +0100
Message-ID: <20261208142155.2730929-6-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208142155.2730929-1-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 1595720051
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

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
index d5ed01538995..74b33e16eb0a 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2926,6 +2926,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 #ifdef OSS_DEBUG
 	pr_debug("pcm_oss: mmap begin\n");
 #endif
+	if (area->vm_pgoff != 0)
+		return -EINVAL;
+
 	pcm_oss_file = file->private_data;
 	switch ((area->vm_flags & (VM_READ | VM_WRITE))) {
 	case VM_READ | VM_WRITE:
@@ -2942,9 +2945,6 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	default:
 		return -EINVAL;
 	}
-	/* set VM_READ access as well to fix memset() routines that do
-	   reads before writes (to improve performance) */
-	vm_flags_set(area, VM_READ);
 	if (substream == NULL)
 		return -ENXIO;
 	runtime = substream->runtime;
@@ -2984,10 +2984,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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

