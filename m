Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=slWQgVW4DG9PeouT/tyOzU13LVWUglQC7xvitIvCNZyZeO5sElIGapS5ylkSHtRCfeMe
	 R3FKRvPGUgEcLapx4rSjoj5n0MZgQP3MpntffXyOOP0vqtuI7sN0hGR+FdCAfw3FHPQgS
	 ZiefUjlaAEXQWEWrOnOaXp8SKynxZu6Go1VDV3O2afnn6Ka6QXefRB2BL6Z+PCCUbF0gl
	 GXzFuSuXSYujIN3bXyq8ynZ9lJM7LIWki5ydDT2jnwMBsie0POzx9M3lEVFZfueBng44c
	 Oww8P24rfUFzOs3p/wqNQSwXTljwMFkEnqfSO96saCVZS459YieiBYWqEZhXRbex4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=AOy/GmArHkkN2QjJwmT/MKDNR/zGpU90pHuCwn1LvQM=;
	b=pl1/JV8DU/zTjo3h3Kr5/Mz7NP8hAjySzG3xa+jQhtE1DF8QtImUJzkgrlZPA7yfvrCt
	 tVIre+FNQar6T4IWCfxaPGDJgpZQzifgJO+Qq82JSqmojKuKWE6ZX28bnz0nhIFb5d+Do
	 SJfKgsxk5zd0551Yg4griLdYxySXRCtjq9RspVxt4QxsxT8sUPjFuiJ53XuFlRJuwoo8/
	 25zaDi8DdIcmlhz2bzX51P+vMCeZKFO4lfd+OoVIR4XyRMCIp7n9CPZ9NifPhTECjdpfx
	 Tkpa3euFuZDYmYZcUyo4URWQBu7yWznQkX8bdTlg6ZW3pHxX9XUnXfcNVsbNGmTsyGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jmdIzZ0j;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hOe+a6Dj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=l4+LGA0r;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VE78zr+O;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C794606A33E
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C794606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jmdIzZ0j;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hOe+a6Dj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=l4+LGA0r;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VE78zr+O
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 46BAF33791;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=AOy/GmArHkkN2QjJwmT/MKDNR/zGpU90pHuCwn1LvQM=;
	b=jmdIzZ0je6Ct25+QHgjBcsXMrJzQPNf7HI07lNFmIrcDxrb+Npal1dn8Me14t+rFmfttDL
	NJrkymTj+d7dlrYnXr8Sv9yeKIpsoXFBUnRkfzBSburdNFjo/XaHJLY+WbqQLhVr2xAzfm
	kExdARFxhGvD02i28n8/1O4StoowTnk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=AOy/GmArHkkN2QjJwmT/MKDNR/zGpU90pHuCwn1LvQM=;
	b=hOe+a6DjfXf0ThgTThEa7bEsvc8AGQwtNNGBck3nEqxfpP1h5ulQLvcAhsvkZMhmYArdU9
	/B22+ILW6sggSXBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=l4+LGA0r;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=VE78zr+O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758585; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=AOy/GmArHkkN2QjJwmT/MKDNR/zGpU90pHuCwn1LvQM=;
	b=l4+LGA0r6dmAR1X/7uIAsoLYb3/3mlxfT0vZhj33qC+lmqeezPdHsoqo0oG1dH8dI0kHNY
	tpYUM2MsbCXZorRQFOGpp2mn7x7oKuwjh7Fp6UCkP4oEkz0M0D0heqJotVv46/WlGMfqh/
	mwvkhdkGaewEnVno7nG6WeTc5EcNqeE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758585;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=AOy/GmArHkkN2QjJwmT/MKDNR/zGpU90pHuCwn1LvQM=;
	b=VE78zr+OOX7yQlLpvraL0rt8fIWxF94kjLSPVF0AXjpFOWFEwK1RLwN27ILIJ0AbZ1/8ku
	Ep/6m7qqoRPly8BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0CA8E1339F;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:25 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 00/12] ALSA: pcm: oss: Further hardening
Date: Tue,  8 Dec 2026 20:36:09 +0100
Message-ID: <20261208193623.58899-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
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
X-Rspamd-Queue-Id: 46BAF33791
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
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.01

OK, one more spin.

Most of issues reported for v4 were harmless or can be skipped as a
feature, but there have been a few real bugs, so now addressed in v5.

Unless an extreme regression is reported, I'm going to take this for
7.5.


Takashi

v1: https://lore.kernel.org/20261206132511.2045464-1-tiwai@suse.de
v2: https://lore.kernel.org/20261206173412.2111488-1-tiwai@suse.de
v3: https://lore.kernel.org/20261207152546.2367344-1-tiwai@suse.de
v4: https://lore.kernel.org/20261208080939.2483722-1-tiwai@suse.de

===

Takashi Iwai (12):
  ALSA: pcm: oss: Serialize concurrent reads/writes
  ALSA: pcm: oss: Disallow multiple mmaps
  ALSA: pcm: oss: Prevent mmap while reading/writing
  ALSA: pcm: oss: Don't process after reset
  ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
  ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
  ALSA: pcm: oss: Change runtime->access properly on mmapping
  ALSA: pcm: oss: Unlock temporarily around schedule() in
    snd_pcm_oss_sync1()
  ALSA: pcm: oss: Use snd_pcm_lib_get_and_xfer() for snd_pcm_oss_sync()
  ALSA: pcm: oss: Fix races at preparing substreams
  ALSA: pcm: oss: Temporarily unlock during readv/writev calls
  ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

 include/sound/pcm_oss.h  |   3 +-
 sound/core/oss/pcm_oss.c | 383 ++++++++++++++++++++++-----------------
 2 files changed, 219 insertions(+), 167 deletions(-)


base-commit: e5f6eae012fbc6139c1919eaa0451c12347597ee
-- 
2.53.1

