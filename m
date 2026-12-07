Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661340;
	b=ybQFI76KjKJI85gGrm9VaDz9LQTAHbDFw69lmZW6sT5VJT9UKMcJG3lq+g+4A+VdEp/d
	 hf+VxzmyseGHiVJcW9CvdfNuKwby+72lwHMXTxGxqTrA/NzWXQMlm9SH4r+yRlPpAJKyp
	 qWvyUUr6iEy+eletuwtxFEF6wUwz/30uwk6v8s79RRORJ8rBIDs62OsjC4b6eZ7oVqrFn
	 cwqIN57IxTcw4ckpShnX5/TKRda2MG1LSeGak3hiUyr6YKKyXp7XJMwmu9fF+3riOO8O1
	 9aTnAPWv79gC+pLx3zpNZbqzGOT+38RDt4hCPFqBFDJ/TglU7CphB2uVNNiK5PRIhFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661340;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=4y8tIGNuuelk0Gp/0ynpxlvHVD7GBcXjThzeaKL2gJE=;
	b=T6MHoqrKCnzkvgoiUNeFetW5e5bUwTWTaVhbxMy6kRNrxs/1OVkOF8B0QldX1LOqXDFe
	 csBhk1N8tmwkjN64ybWNqxCf05Zvf3YeC0b3SdMuZLr2RU14HJDDknGp76sdRyM2M5Ehv
	 Xrgq08sYmgAK+5uX/wvVB71myvWuDoJNV01jvcnX3L2qg5SxYUA7MIm+Nazmn70GtUGbt
	 OqaPdLHJ3M+05Wuf0l2U5rj1C3i2RpG9nKWVZac1CIa1xMkqbjGe1UCRSTVsfxL3YgY68
	 DwDO9Wfbdp5nEJFoA9uHvEtqB3vwIjm95JOFLRiC7Ubl6Q+g2WpYG7RFvPcW+GGiNNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kVlJ35eb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q262WepF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kVlJ35eb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q262WepF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6098D606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6098D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kVlJ35eb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q262WepF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kVlJ35eb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q262WepF
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 61A71383BA;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4y8tIGNuuelk0Gp/0ynpxlvHVD7GBcXjThzeaKL2gJE=;
	b=kVlJ35ebjb7/MD7r6/i5X8KsofVAzqqyziWX1Vc3HbSmvHOa2Xqto3mYGimeXOPh3ihaqQ
	Wx8ZTcXtZq536UHvdc6F/TZbEFtrEoPK+BmxxJVyWZNp4ATKzEdQ4ijHvAKuyP4Ge5aOZn
	2yOtFB5B7afHU6M7+QdIirsaGbd4f58=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4y8tIGNuuelk0Gp/0ynpxlvHVD7GBcXjThzeaKL2gJE=;
	b=q262WepFXPDq5Y6R5cHmoN/ufb1jpe9pbqb+UMe7BBB2oGEZVtIGQ2j3jHkCQgYyxWKhpd
	Hnjg+EA59t6fAfCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4y8tIGNuuelk0Gp/0ynpxlvHVD7GBcXjThzeaKL2gJE=;
	b=kVlJ35ebjb7/MD7r6/i5X8KsofVAzqqyziWX1Vc3HbSmvHOa2Xqto3mYGimeXOPh3ihaqQ
	Wx8ZTcXtZq536UHvdc6F/TZbEFtrEoPK+BmxxJVyWZNp4ATKzEdQ4ijHvAKuyP4Ge5aOZn
	2yOtFB5B7afHU6M7+QdIirsaGbd4f58=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4y8tIGNuuelk0Gp/0ynpxlvHVD7GBcXjThzeaKL2gJE=;
	b=q262WepFXPDq5Y6R5cHmoN/ufb1jpe9pbqb+UMe7BBB2oGEZVtIGQ2j3jHkCQgYyxWKhpd
	Hnjg+EA59t6fAfCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F3ACB1352B;
	Mon,  7 Dec 2026 16:35:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fpzqMFjgFmtNawAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 16:35:36 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 0/5] ALSA: Add snd_device_free_sync() and some usages
Date: Mon,  7 Dec 2026 17:35:27 +0100
Message-ID: <20261207163534.2395807-1-tiwai@suse.de>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.994];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Some driver have a sort of "add-on" drivers that can be arbitrarily
unbound (via sysfs) while the card is still in use.  The unbind of
such a driver may lead to unexpected accesses like a UAF.

For making to fix such a problem easier, in this patch series, a new
helper snd_device_free_sync() is introduced and apply it in several
places.

It's rather a weak hardening attempt.  Ideally speaking, we should
have a more strict control of unbinding and resource lifetime.


Takashi

===

Takashi Iwai (5):
  ALSA: core: Add snd_device_free_sync() helper
  ALSA: emu8000: Fix potential UAF at unbinding
  ALSA: emux: Fix potential UAF at unbinding
  ALSA: hda: Use snd_device_free_sync()
  ALSA: gus: Use snd_device_free_sync()

 include/sound/core.h          |  1 +
 sound/core/device.c           | 17 +++++++++++++++++
 sound/hda/common/codec.c      |  2 +-
 sound/isa/gus/gus_timer.c     |  4 ++--
 sound/isa/sb/emu8000_synth.c  |  2 +-
 sound/synth/emux/emux_hwdep.c |  2 +-
 sound/synth/emux/emux_oss.c   |  2 +-
 sound/synth/emux/emux_seq.c   |  2 +-
 8 files changed, 25 insertions(+), 7 deletions(-)


base-commit: d2725ff1ae17052d2fa9424ae295fc85493d1510
-- 
2.53.0

