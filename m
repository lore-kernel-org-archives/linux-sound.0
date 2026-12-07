Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657152;
	b=mIo2nvxPCSsZ2q6dMG0kLIRFqY0alXVs4CF+AjIok9gac5y3qfqsbyRaP3uOZeD7Hv80
	 QBfN9G8Du5wug+tBfDJa3FzZJyM+sT0NW45Hj97tZn/riAOi0Z/Jgr6y4v6qxfYKs7a6k
	 rXgSlRNvSjj/LgXp/v/N0pEpaIFWINjSMUenTvRLFUhxDOAfJ275m50eIXVd+VNvZIDeA
	 3u+2ThNbrauT84Dmb4mcno+co7m5X8i5KYwSIqJ6k76u/BPxq8QQXiBixdVs375zbJT7g
	 KBagOg4dMwY2WamIEFHd7m2LKdx8rkWXWCIkUyKpJrahpCyrVtLtdLmEaYZMeP2do5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657152;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=iRciOMR49KeXX4Ch2lSNESvvFhg5ausC5NygEPlFLi8=;
	b=3e6tBY+NlW1s2D8D+RoYtkOpd1ulh5+84SVVI76wkVYLScciryEFKF6+yWT1vlb3t3SW
	 RaVBN3E0ndFNbsP1DnE+48YcoMyk1m+rDv+83FbkUj7/L3L6hBrPkIW8Xdp+2PXttZtgK
	 wNNn0d63IXuZv+Rya+16a5eiocIXGU9Tw42E9raz78wAX+iWxJfSWgjijQoWdUvThyOE0
	 OfwqKVjAODGjsvR1zs2NWtw46l9y06W1nx7gBNA/pGKhZig+hhNzhxtkmDws5pV2FCAdl
	 adEbZXczDb+qiNviYcLT96/xn6Jbb+AA1Grs2wb4np0ghgk1UMjwWNgNEg310/H/YQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rb5+XKww;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h60BpZA7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rb5+XKww;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h60BpZA7;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F83C606A696
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F83C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rb5+XKww;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h60BpZA7;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rb5+XKww;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h60BpZA7
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DBBDD2006F;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iRciOMR49KeXX4Ch2lSNESvvFhg5ausC5NygEPlFLi8=;
	b=rb5+XKwwSk9+CXNXu4EZNxBUl2AOMPm55rJPg2RHEImKmZVQl7GPx7RtJHXB5wcgZTaWR5
	To2RMai5eehQZGwhhAAJhTNT6RYqLNq2QaQcBuhsWxne3q6EamdCgLbMghHPV9cKel3Q0E
	pVLbpnE8/Bp4jZ8ES405UdITUl6q9yw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iRciOMR49KeXX4Ch2lSNESvvFhg5ausC5NygEPlFLi8=;
	b=h60BpZA7SifDrRrhjRHpRJeAU7wtsCrOxWaNHEF3r9ykDWqc8JgbhuZ3TehHVe9uAeNof2
	QUjvvO/9I4nDNOCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=rb5+XKww;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=h60BpZA7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iRciOMR49KeXX4Ch2lSNESvvFhg5ausC5NygEPlFLi8=;
	b=rb5+XKwwSk9+CXNXu4EZNxBUl2AOMPm55rJPg2RHEImKmZVQl7GPx7RtJHXB5wcgZTaWR5
	To2RMai5eehQZGwhhAAJhTNT6RYqLNq2QaQcBuhsWxne3q6EamdCgLbMghHPV9cKel3Q0E
	pVLbpnE8/Bp4jZ8ES405UdITUl6q9yw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iRciOMR49KeXX4Ch2lSNESvvFhg5ausC5NygEPlFLi8=;
	b=h60BpZA7SifDrRrhjRHpRJeAU7wtsCrOxWaNHEF3r9ykDWqc8JgbhuZ3TehHVe9uAeNof2
	QUjvvO/9I4nDNOCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E4396139E2;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T7
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:48 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 06/12] ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
Date: Mon,  7 Dec 2026 16:25:34 +0100
Message-ID: <20261207152546.2367344-7-tiwai@suse.de>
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
X-Rspamd-Queue-Id: DBBDD2006F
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
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

PCM OSS layer sets DSP_CAP_MMAP bit unconditionally for now, but this
should have been advertised only when the mmap is supported by the
hardware driver.  Clear the flag if runtime->info doesn't tell the
capabilities.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 1fd966d57e38..df33aa23bfa0 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2087,6 +2087,11 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_substream *substream, int res)
 			res &= ~DSP_CAP_REALTIME;
 	}
 #endif
+
+	if (!(substream->runtime->info & SNDRV_PCM_INFO_MMAP_VALID) ||
+	    !(substream->runtime->info & SNDRV_PCM_INFO_INTERLEAVED))
+		res &= ~DSP_CAP_MMAP;
+
 	return res;
 }
 
-- 
2.53.0

