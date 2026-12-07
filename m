Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657156;
	b=JH+U+s98R/o42/N+m8EXUr8V0BNMNmBNNYFFBp218keBCq2T7jxNiiGhoHOQBsekt0v5
	 5PzA6AecFGwYAUaTTkAZdialE6o+ilDzr+mmBIM4Ad9zNzjUD21HwVRjhgUJx4+O8HgaM
	 OWiZ3SoHJqO+NhJewYnOlBoyqqotoTC67+QTyCp20AB5S/fMADZ+0RlWjxZ6vNSYNo+vo
	 JcFkyPb8jM5ynWud9GYyHGXHinxNbgxxGyGrMSYajzBT15YstILnVUWLMbrVxZ94yKgMX
	 2T93CbrAVpTHt76U+96gvXYGSicCZwJDN9Y0/SA1ahuWrVImv95zLTGCQQlZFo+lgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657156;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=OSOwK80KY12Q1cGwFQTipLCSqM9NCZn+kWCS3J/uMZ0=;
	b=H+2+4M9HtCv7+ANY+oqloYo5klNMBrDBREQmgjnAhA8ApeyeakjCtMMpyNsjNqF7AkMo
	 2iHXWh1ft53N0B5hRnVQdip+W6DHzdSuXpV9tzXCKzfTNR4EXM6o6i48E5SwoU6y0Yzg+
	 BdAQ1Czz/E/3SbG2UpslT+7EIrjNsqxIaMRj1wceXvSLA6HZNA15NvzB/PXg0Ippil6BW
	 BKEYZcaLt5ihRb5cq+TGFeg3jJDVovn5p2Xqx/1boRNO8ZbAcTBlIQdyd+9Xlmo4ojwhp
	 Xr8UVpGaJYtt9S5sAhpQY7T8XdxOgGzPvSSaakwzexIMW+JiG1tAnqeKgSC/7T1yfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kAG+UX9u;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b09fshQG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kAG+UX9u;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b09fshQG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823F1606A698
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823F1606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kAG+UX9u;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b09fshQG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kAG+UX9u;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b09fshQG
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D1D9C3F330;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OSOwK80KY12Q1cGwFQTipLCSqM9NCZn+kWCS3J/uMZ0=;
	b=kAG+UX9u+II8ervVAex7UJeCHsxbo5dZz9S/aQzLWw+cXLvrPdH/3JrtFVMeyNAI7AebMM
	ebDJ5Aw6qIjt7CxyxDS524Ks8Cw9pwaz+E3o20aPTVjxVQZEnfLUYIiABfgTbk/C9HUIAo
	cBY0hcvYXfLbJNGFKJTOX5pYP222wAM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OSOwK80KY12Q1cGwFQTipLCSqM9NCZn+kWCS3J/uMZ0=;
	b=b09fshQG2QCAwnhRbB1YLBUR57if8EvEPk93i39lccWqVgvWfKBKFagiNLazkIfu8IDJ51
	kMZkKyK5176FrgBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kAG+UX9u;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=b09fshQG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OSOwK80KY12Q1cGwFQTipLCSqM9NCZn+kWCS3J/uMZ0=;
	b=kAG+UX9u+II8ervVAex7UJeCHsxbo5dZz9S/aQzLWw+cXLvrPdH/3JrtFVMeyNAI7AebMM
	ebDJ5Aw6qIjt7CxyxDS524Ks8Cw9pwaz+E3o20aPTVjxVQZEnfLUYIiABfgTbk/C9HUIAo
	cBY0hcvYXfLbJNGFKJTOX5pYP222wAM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OSOwK80KY12Q1cGwFQTipLCSqM9NCZn+kWCS3J/uMZ0=;
	b=b09fshQG2QCAwnhRbB1YLBUR57if8EvEPk93i39lccWqVgvWfKBKFagiNLazkIfu8IDJ51
	kMZkKyK5176FrgBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BBB3D139DE;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T6
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:48 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 05/12] ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
Date: Mon,  7 Dec 2026 16:25:33 +0100
Message-ID: <20261207152546.2367344-6-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207152546.2367344-1-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: D1D9C3F330

Move a sanity check of vm_pgoff to the earlier stage of
snd_pcm_oss_mmap() so that it can be done quickly before the locking.

Also, move VM_READ flag just before snd_pcm_mmap_data() call, as this
workaround is needed only at that point.

This is just a small code refactoring for optimizations, no functional
changes.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index f5de0a283cb4..1fd966d57e38 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2951,6 +2951,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 #ifdef OSS_DEBUG
 	pr_debug("pcm_oss: mmap begin\n");
 #endif
+	if (area->vm_pgoff != 0)
+		return -EINVAL;
+
 	pcm_oss_file = file->private_data;
 	switch ((area->vm_flags & (VM_READ | VM_WRITE))) {
 	case VM_READ | VM_WRITE:
@@ -2967,9 +2970,6 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	default:
 		return -EINVAL;
 	}
-	/* set VM_READ access as well to fix memset() routines that do
-	   reads before writes (to improve performance) */
-	vm_flags_set(area, VM_READ);
 	if (substream == NULL)
 		return -ENXIO;
 	runtime = substream->runtime;
@@ -3009,10 +3009,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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

