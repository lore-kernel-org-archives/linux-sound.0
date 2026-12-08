Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717389;
	b=CsODcytaZqFj3XVUsZi1rA7NYYQV2SYCbGLFNBWoSc1Hf0GSDBdwpDAU6ePo0LymbRXY
	 IDwTJDLdk+YRQ5eg5mJHw2ACoETLetCv3yUzStC8+Yt/b0jvSR/pIVUzEUas0yl1HI0IY
	 1/+YOu9XLdi060MZPHShjGec5f/D0RLjjkYSU94pKaUq4UiqUXfVQjikTQ69yXEF20yok
	 ybV8QxAHwMIbXUhticI2RnbTFt18het6xfDVKu03gI/KscDPfBrJaM5hAVklMzBtzYmcq
	 bUHOOjonTTOcmLBt6tNbxFYqzFWXNDGW3w3dUwp0mMUEf34yXqUSt0pkShir1hRZEFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717389;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=EMygUjBq9jNhNUspBM0aAl1ojfMotnBLnufgQ7RgQw4=;
	b=CxyUPLNJ2umJrZ9JM///yPQILvfSNXZQCI0ysPqqloqJ5t3/Dz61xXglSqFPE2Zg9TS9
	 NHQGXvXslDN1SiGgzgAGFE40D5SaB9WgfxB6igFRyvkx0u4nSrbTNUo82IRoqZxsL5Zn5
	 zniS7WgQ9EEwvOAmwgftTvQUBC5BTJTZYdEqKSv+IGuCnlKnyETbYZWr5C5ET0ZZ0hbTK
	 I2yT++E0/Fps9bHaHRkhZS1RFmNYDToNxuC6NOD3gDypGzWvm0R+qsPeRcW3PufaurfUT
	 Pvqj8szrFWITq8tEq7iKYSHbDmo3/1Gp0N1nYaECub3yZhe+uy7e1cGRZPCTFAM7/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VULSF0GJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=513Ak0VN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LJ3h+dY0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="oMT52/qO";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40E5606A334
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40E5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VULSF0GJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=513Ak0VN;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LJ3h+dY0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oMT52/qO
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C3CCE20078;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EMygUjBq9jNhNUspBM0aAl1ojfMotnBLnufgQ7RgQw4=;
	b=VULSF0GJDUnl1JpoEFwXKtMWn9q6kZVtYmKsPeCRLJnA4gKRDSBKu2ncOjxi3GaWzSahm+
	c67UiIrKaYprvNtPzDSkyW07JXCIkpY07mOE4XCA2wwWf/ixcT89LfWPriVBLnJZs7LHBV
	f4Zd+mWZdjAjnFZxmxuiJUO5/EG4NRU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EMygUjBq9jNhNUspBM0aAl1ojfMotnBLnufgQ7RgQw4=;
	b=513Ak0VNYpgGPMfwejj1/DXZ4DHlb7re9D//AjwBshShcumT4KzR5uRwjqm83Qy39AmJSZ
	tRs1uMCf+irndICQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=LJ3h+dY0;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="oMT52/qO"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EMygUjBq9jNhNUspBM0aAl1ojfMotnBLnufgQ7RgQw4=;
	b=LJ3h+dY0tJSKI1cmYZt/xtiTa69NsOd1ju8usLi/lEmEGNXjb4qY5r5q8WdrDSLy/RXyCM
	GdHK/0leuIYTqZOTVjIVO542eBW/pDgKqHmAa39NNea0XX2vJtGDG6ztg+L9bfXs5BMVCb
	psRXX5Cea5cPRomUiAQgw6WDbcH2z0o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EMygUjBq9jNhNUspBM0aAl1ojfMotnBLnufgQ7RgQw4=;
	b=oMT52/qOliA6ojIWuaVpkawowANs9hPIqHZzs5yy1l+PDwwc3UNTXih2woNGXCKtgIBWqT
	wlbJIRh9cerGDRCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 53F2E139DE;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:46 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 03/10] ALSA: pcm: oss: Prevent mmap while reading/writing
Date: Tue,  8 Dec 2026 09:09:30 +0100
Message-ID: <20261208080939.2483722-4-tiwai@suse.de>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: C3CCE20078

A concurrent call of snd_pcm_oss_mmap() during reading/writing may
lead to a free of the currently-used OSS buffers.

For preventing it, take runtime->oss.buffer_lock in snd_pcm_oss_mmap()
with trylock, too, and return -EAGAIN when it's called during a
concurrent read/write.

Reported-by: sashiko-bot@kernel.org
Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 87792d7060ea..6d23998a86d5 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2945,12 +2945,17 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	else
 		return -EIO;
 
+	if (!mutex_trylock(&runtime->oss.buffer_lock))
+		return -EAGAIN;
+
 	/* use mutex_trylock() for params_lock for avoiding a deadlock
 	 * between mmap_lock and params_lock taken by
 	 * copy_from/to_user() in snd_pcm_oss_write/read()
 	 */
-	if (!mutex_trylock(&runtime->oss.params_lock))
+	if (!mutex_trylock(&runtime->oss.params_lock)) {
+		mutex_unlock(&runtime->oss.buffer_lock);
 		return -EAGAIN;
+	}
 
 	if (atomic_read(&substream->mmap_count)) {
 		err = -EBUSY;
@@ -2989,6 +2994,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 
  unlock:
 	mutex_unlock(&runtime->oss.params_lock);
+	mutex_unlock(&runtime->oss.buffer_lock);
 	return err;
 }
 
-- 
2.53.0

