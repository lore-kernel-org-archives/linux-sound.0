Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717389;
	b=TNdqlAjL5wo9TkJkv2V/JTvv+2des7gB1zsO8H5yO81xNO6KO5z4tKOyoYp/uGuTlJy1
	 xX24fVqrheF7Enr3pRYNlbTnDti+aqvGOuxkd6nyjAc7Tr8ydcUMGLw47cJJc7VtJ/fTb
	 ilgf4KToFHkml+XiARxLXHTmj4I8DXeOkwyOu2cW7WnAdSnPS/+45FVhD2SPkVC1QBFF7
	 FMGDlDGBg2Y1KPhCrBMWmE9OI4Fgfb+07JtVvkzmeWk9kzMDaEXdnQ8GALk2zwV5rVjTp
	 P+pKV7WQy2Dk3F7aMHFSHg4yOHKKxkoZTyHrroDb8nfYWPplOPpFDPkYbp7E2Phrd/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717389;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=COHQiccK/sFbPcprNW525xBUYAlxUeE1uOSYvWkTi9Y=;
	b=Yj7T4U9/mz1kLhfshKWSoi4uRyRJfTZ/Ib3ZaThbkIizIKopowPtteDEVLYb+1kQkE84
	 Zjbkkcwcm4NI7fUAarN4UrN4D/2mOIsbZfJuZA40aIV+7kb0yMxrgwr6zgU6oTZqICobG
	 fAnBxn9+IrYBwzbc0i/PuznZPIOA/rI8Ntc0zRZEwTPogutqiWsJO6Kqc2hUjwE405v17
	 KQeDz/b0nHXK9f5gxfnBebii5aZ8dCijCo5pFLFAjo+SwMfDlE3QsGsWZuHlx9RU3NasM
	 rK2g+lxSy0hPJMMCQ73lxC/1TmobKXD9fLq6UNgKXMmceq0i3CKk6ImUuVjQ0zy9nJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JUSsbUQV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=peLeHIPR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JUSsbUQV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=peLeHIPR;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA195606A333
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA195606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JUSsbUQV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=peLeHIPR;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JUSsbUQV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=peLeHIPR
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 67D0933A75;
	Tue,  8 Dec 2026 08:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=COHQiccK/sFbPcprNW525xBUYAlxUeE1uOSYvWkTi9Y=;
	b=JUSsbUQV8YZ+e+NeNm8dYI+1Bir95xWEgj9eSyIhS5F566mZX+VuSuCYU4hRGVa7lxi5v8
	BRpKFccQabWlGY2lDUzJYNko5YVinXIS9EqUWVswZROjg+hP7iwzP5XXE1Byt3BxGT+k3R
	jdZJNqfqthj+soklMYN5IuLVOEYw2QY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=COHQiccK/sFbPcprNW525xBUYAlxUeE1uOSYvWkTi9Y=;
	b=peLeHIPR/LJZybgOEjT0FplZa+lKOV0ejeaooY6LB0aBWD171KKIBQtwiR5IvBGGCWmSI2
	E5MgI/q4CKlQdXCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=JUSsbUQV;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=peLeHIPR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=COHQiccK/sFbPcprNW525xBUYAlxUeE1uOSYvWkTi9Y=;
	b=JUSsbUQV8YZ+e+NeNm8dYI+1Bir95xWEgj9eSyIhS5F566mZX+VuSuCYU4hRGVa7lxi5v8
	BRpKFccQabWlGY2lDUzJYNko5YVinXIS9EqUWVswZROjg+hP7iwzP5XXE1Byt3BxGT+k3R
	jdZJNqfqthj+soklMYN5IuLVOEYw2QY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=COHQiccK/sFbPcprNW525xBUYAlxUeE1uOSYvWkTi9Y=;
	b=peLeHIPR/LJZybgOEjT0FplZa+lKOV0ejeaooY6LB0aBWD171KKIBQtwiR5IvBGGCWmSI2
	E5MgI/q4CKlQdXCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C948613A20;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T8
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:46 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 07/10] ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()
Date: Tue,  8 Dec 2026 09:09:34 +0100
Message-ID: <20261208080939.2483722-8-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 67D0933A75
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
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email]
X-Spam-Score: -12.01

snd_pcm_oss_sync1() is called with runtime->oss.params_lock, and
keeping this while calling schedule() might lead to a blockage for
other tasks (e.g. dropping the stream concurrently).

Unlock temporarily while scheduling as a workaround.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 8417e0fa4970..08d21ddf7fc4 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1641,7 +1641,9 @@ static int snd_pcm_oss_sync1(struct snd_pcm_substream *substream, size_t size)
 			set_current_state(TASK_RUNNING);
 			break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		res = schedule_timeout(10 * HZ);
+		mutex_lock(&runtime->oss.params_lock);
 		if (signal_pending(current)) {
 			result = -ERESTARTSYS;
 			break;
-- 
2.53.0

