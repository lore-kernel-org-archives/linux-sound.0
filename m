Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=YaxhWzeOTsr8Yk5QVi+rdwiOba3HbpKewQAqBD2YXPuXtaU8ON70cMkx0b09VV2Nesij
	 oCShmFUe0KTLMgGjTeo+7oUml2adsFkAa2loArYLfq6XHhWy+oGMPR6FgQmFAYqELVqrZ
	 3xOTHEqUjtj36tjBFlHi9vvir00/w8VjkQJGkLYVWwwC6RpsXPipYX0l/kd3Q7KUWuPU+
	 vW/pQndsuyZ9RflYAvtTVapisinpgZSnSOd+Eoyc4ahCZcZ1VQjpF6QHKEkn4HQzVr1lQ
	 hpUd840E9rw0SemGWJ/WCwQu9zsolSc3H7DmKZ6Sua3WVZ5dTDOqVALfKImRLzTlfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=u0dO11ff4fzd1idOZNZMhfFqnJ5eUIR2OL/rrGSdxtw=;
	b=jOtVPNcayRUaEMZKYYvYx5kzs49JHNpF/lzgA4WensVpS1Og0LKVQqwhp8HuSScv4iIa
	 iNkUhMsjs3pzuEZ1Gn4mrVog3rTgbhp0xe000dnJweotCX/04ulzj/54QHCA83QPf/22h
	 rMHFcWinNo1DuKjKAO/J4894xLXX83ye0PC0GwZeVBXVZkfFkFqU+Bk+JlzkhVnCrkAJy
	 a+EF1rxk/UWkkh2HYeZf4oVnbsWpDSW/sPOTd/4dM0+Xn0e3y6nUehgFUDtCAZNteIpks
	 a0d2VxuSdAmiZzt5LMnuYDGPPSXXR4FbETe+7sdjDD1QhExtvn09Qm3GRoOzCoYDd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=d9ws5MYu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="WdK3wG/Z";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=d9ws5MYu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="WdK3wG/Z";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8BB606A336
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8BB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=d9ws5MYu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WdK3wG/Z;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=d9ws5MYu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WdK3wG/Z
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A24A021D81;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=u0dO11ff4fzd1idOZNZMhfFqnJ5eUIR2OL/rrGSdxtw=;
	b=d9ws5MYuHLyebgxpX6/AiaPcIFAF/+LjP4YmLNPFCUQT4E+LpkknvlfaP/xgOlbq1ce53M
	77vEUuLxvVxXY03mJ1C1TKzgptqZOOFpXhBA3mXjYsMmyeAf3X1xMP8LpBiYc6c9X4XObP
	0IvQqAryR2gnhmxcw8xt6kzHjwjndGc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=u0dO11ff4fzd1idOZNZMhfFqnJ5eUIR2OL/rrGSdxtw=;
	b=WdK3wG/ZjI2jHIz4SpB5kaN7F/zbOm5qAM3y1VMmGNPXrXFGo1IxB5kDAFc63hMkM2ZcQ5
	ZhIUgNscQUKqP4BA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=d9ws5MYu;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="WdK3wG/Z"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=u0dO11ff4fzd1idOZNZMhfFqnJ5eUIR2OL/rrGSdxtw=;
	b=d9ws5MYuHLyebgxpX6/AiaPcIFAF/+LjP4YmLNPFCUQT4E+LpkknvlfaP/xgOlbq1ce53M
	77vEUuLxvVxXY03mJ1C1TKzgptqZOOFpXhBA3mXjYsMmyeAf3X1xMP8LpBiYc6c9X4XObP
	0IvQqAryR2gnhmxcw8xt6kzHjwjndGc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=u0dO11ff4fzd1idOZNZMhfFqnJ5eUIR2OL/rrGSdxtw=;
	b=WdK3wG/ZjI2jHIz4SpB5kaN7F/zbOm5qAM3y1VMmGNPXrXFGo1IxB5kDAFc63hMkM2ZcQ5
	ZhIUgNscQUKqP4BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 75B33134C6;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 00/11] ALSA: pcm: oss: Further hardening
Date: Tue,  8 Dec 2026 15:21:41 +0100
Message-ID: <20261208142155.2730929-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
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
X-Rspamd-Queue-Id: A24A021D81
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

Hopefully the last shot for this series.

v5 addressed a few issues Sashiko suggested, but mostly keeping the v4
stuff as is.  One new change is the additional check of reset after
read/write.  This isn't perfect, but it covers more, at least.


Takashi

v1: https://lore.kernel.org/20261206132511.2045464-1-tiwai@suse.de
v2: https://lore.kernel.org/20261206173412.2111488-1-tiwai@suse.de
v3: https://lore.kernel.org/20261207152546.2367344-1-tiwai@suse.de
v4: https://lore.kernel.org/20261208080939.2483722-1-tiwai@suse.de

===

Takashi Iwai (11):
  ALSA: pcm: oss: Serialize concurrent reads/writes
  ALSA: pcm: oss: Disallow multiple mmaps
  ALSA: pcm: oss: Prevent mmap while reading/writing
  ALSA: pcm: oss: Don't process after reset
  ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
  ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
  ALSA: pcm: oss: Change runtime->access properly on mmapping
  ALSA: pcm: oss: Unlock temporarily around schedule() in
    snd_pcm_oss_sync1()
  ALSA: pcm: oss: Fix races at preparing substreams
  ALSA: pcm: oss: Temporarily unlock during readv/writev calls
  ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

 include/sound/pcm_oss.h  |   2 +-
 sound/core/oss/pcm_oss.c | 362 ++++++++++++++++++++++-----------------
 2 files changed, 203 insertions(+), 161 deletions(-)

-- 
2.53.0

