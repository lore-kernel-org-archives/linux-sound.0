Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297670;
	b=gVZlus05/NMM8QKejH5xgExOEQYxMiVm5cA4+uMWZ5M4pKEfJiXRh9wyld7r61t5YlXX
	 /u8xZu8dTb8/tclD696t65M/8jhQBGAKUOdKpK09NU57XI2Q7AC+N6FrMd8Hh3eDDXdzE
	 fEX40qy1Ur560kAVINOSQyP2cgxpKm4oiXP6TMCnqc+fk0DbD1D+xsq1ZN3CcOKWswQK0
	 dm57u4FNgCtz0SGxYT+rxL+7AO+W2C61N4V2g0A/DimdWCkDxqQBEFSL6t8yWEbL40ZmU
	 I9Q1bHYjrUvMpgBZzkJb5XEEn9N3Eh33wFuB5yULYDUN1QDXqWLvuVlhb/H/3jJlSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297670;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=cGdvwcgvgPJsOrLobpUXZiKjf2u3PN4gt+QXw/ZRZEY=;
	b=5J+9E+BmWlCsQvERYNaxgYx+7HQWfeOwMddm65XIIu7OG/5JV0X+j5fDT9AG1MSOp7fw
	 VctqUZHLE51wAFODF6XtI2QyxU2LEGZbWpBzqGrjA4O9DQ/J4tUHysenUzCIhjSn6ktwN
	 yPv9+S28xQb+Y2N4ckCoa5PkIClS3F/03Q0RC0O1rkLJPBzPi/T70szrZpRn8zCwsPYXy
	 cv5PTA7C+TYAQXgvWh9tH0pVs+JN57nfgGzCc5TdAXp3Y+P+uPZIHOO1JWn950OG3Q9ls
	 XMBJtPL75ofpaOpCSMHYMolsdFUkz6FnNXJ3J3ncV89/0cnFUtaCi6XPM6mfDFzC3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Fcjcli6k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gDufOVLg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NLtM1KKR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nTiQ3vAy;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E5E606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Fcjcli6k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gDufOVLg;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NLtM1KKR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nTiQ3vAy
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E1B2634F9D;
	Thu,  3 Dec 2026 11:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297668; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cGdvwcgvgPJsOrLobpUXZiKjf2u3PN4gt+QXw/ZRZEY=;
	b=Fcjcli6km+dbSoqUlUw1scLp8AVoCdjWdKXRnwyrhG8gUfBptZyK4fyNU97PYvNJySESj8
	09OeXgcyN1d444YjVboSI8dMdoZYjt9n6sk/fk6LrucaGotp2IZOseX+ldGvs7F48rhuUp
	aboGWvjPvLiBcX6+O+Cp1StFu0Izc14=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297668;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cGdvwcgvgPJsOrLobpUXZiKjf2u3PN4gt+QXw/ZRZEY=;
	b=gDufOVLgae0fWg6jzk9TMHhFVuZc1m4w+m48nWfG7+Q3KEydX8R9wVsGaSitLS0b97oJ1z
	oVJDvUTvZLCgb8Cw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297667; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cGdvwcgvgPJsOrLobpUXZiKjf2u3PN4gt+QXw/ZRZEY=;
	b=NLtM1KKR3yacZMwCd+9CPzOrP2E6bqDIjtLCsrff8UUQXvUO+mrwYldpfL1f4iCzy51+J7
	cISpnWBxNcJE1qkjXKGOZZNFsR1qxhx/N2fpkTNLd1jyEtQYmu2zUUDjnoiCapVY6aQIFg
	rKqMZyZzjgcVxhQCrSiulgHE4YkNHIw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297667;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cGdvwcgvgPJsOrLobpUXZiKjf2u3PN4gt+QXw/ZRZEY=;
	b=nTiQ3vAyWNWGZ6KOtAQd+lZyFcrGlLoP1ZKFPW2de/vkYWNpD3Ud6ieNL+6fL8DNY/3R2w
	Mg2ceYbFS3bUHUCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A1A831348F;
	Thu,  3 Dec 2026 11:34:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OdDaHcNTEWvfZAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 11:34:27 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH v3 0/3] ALSA: pcm: Workarounds for OSS mmap issues
Date: Thu,  3 Dec 2026 12:34:19 +0100
Message-ID: <20261203113424.1222171-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

Yet another respin of a series of fixes for attemping to paper over
the issues with OSS mmap.

v3 addressed a couple of issues reported by Sashiko, and dropped one
patch that turned out to be harmful.


Takashi

v1: https://lore.kernel.org/20261202155431.720872-1-tiwai@suse.de
v2: https://lore.kernel.org/20261203084041.914026-1-tiwai@suse.de

v2->v3: add the check of runtime->oss.params in snd_pcm_oss_prepare()
	more strict checks of buffer changes in hw_params for OSS mmap
	drop patch#4 (ALSA: pcm: Don't reallocate for the same sized buffers)

===

Takashi Iwai (3):
  ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
  ALSA: pcm: Reject hw_params with buffer size changes while mmapped
  ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap

 sound/core/oss/pcm_oss.c |  4 ++++
 sound/core/pcm_memory.c  |  5 +++++
 sound/core/pcm_native.c  | 16 ++++++++++++++--
 3 files changed, 23 insertions(+), 2 deletions(-)


base-commit: 9b7d2f4e334e15ed0b854bff18b7e6bcbe89f847
-- 
2.53.0

