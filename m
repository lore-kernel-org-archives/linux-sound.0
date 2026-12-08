Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717389;
	b=aVcPRYKwhbWzfi5gZUoooC0vJtC6A/OU4JIgwHVnpOJNaCZI+pY53UZMedpNB+cVnULz
	 uN3e0X1do3jEjFN4CDAk22kyyLNQQow3hcaukJurh+WVqa5Wcx4CSgXcLyUOrwVlh8kHi
	 r7xf46kGX4XMvVTcsta3zqey+D8mInb9ARJoojLUAcpyyp5Y9Hwmr9Cx1gcP/reDKedJG
	 1sPruqbR/7QpdpcWdOA5dsrPhcPMikQSzy6fSmneT3g17xc/L7/VEYbsKVjeWC9zFQ43I
	 lHp/I1DVE/5F1kTd6CPHAoQPGGwJsJYRovCee2WJ2YEalVfvCrCrhnJyu8WE/S6f0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717389;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=F3DtCvlxTPcoJlNpEkZi9zjs1SkPsJwSX74PI8Dv1fk=;
	b=sEtREphJci0Mhpby88tA0wVducVjvfUKkTO5raJSMAiJuUxIaVsXGq47qRdjQqKMheB8
	 hMlGa/oTcV7W4n1p9e/8b5zhcFt4yESU8cOsWTwTBhp1kuJsSyweFTRyITrSRP8gSNN7L
	 JxBdyWhzjUztVLDB15w2a79afUp+JnAmBgQqQ/ZYEg+dn0q/qwYKnYJ01zvV4huLlQJ48
	 jqlc4KdoGdNspJrTWylo3YaS4ehmVWzffdB7wif1gLqQXqF00veU3BrXbac0GKnsq8wPh
	 +pVh8FVuQPLdgdRaWac3OJSFe9BZR7YtXInl0saDaD/Kc/vqMZlL109yWKKdti3IfuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SAKn7MBe;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="qj9/P5ai";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YyM2I7mr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pyy21WcT;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDC6606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDC6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SAKn7MBe;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qj9/P5ai;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YyM2I7mr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pyy21WcT
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 29C3333A67;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=F3DtCvlxTPcoJlNpEkZi9zjs1SkPsJwSX74PI8Dv1fk=;
	b=SAKn7MBewYCsqRsouoOYRj4WftkuncDJEKdZ+pchZwz2xhvsNlXiUYc1AAswO2unSIVkgg
	XZIbYI8Xz4pWbRIfXy+2vhmaQsv40Td3LwCluRKSyj5CxiLo09NplFDgB2/wyjmnI4B++l
	K8Mk0gsuf5zEDwwmSqSF+u/+hipTeUE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=F3DtCvlxTPcoJlNpEkZi9zjs1SkPsJwSX74PI8Dv1fk=;
	b=qj9/P5aiaGRzr3PVmRs2qXSxSBvm7cVIbgHxPoQk6ywoPdP7X46L3rKRZiIK36BmfYHNhX
	KEgCSrsEPofxdmCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=F3DtCvlxTPcoJlNpEkZi9zjs1SkPsJwSX74PI8Dv1fk=;
	b=YyM2I7mr/xO9O9SmfPYr5fPNsGfSchJyo9MOiP5FcAHXKA8mX7H01Bgt4ADn0Igbff2s1h
	O0z3MUGDTSiTKGkk33zX1k0DIW75iNfaNfi+NzHGnwCT9yj42x+E72PwjgGzxggsgOso1A
	YbEYkSvWqAThusjkAanfqj7LpI+bEXQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=F3DtCvlxTPcoJlNpEkZi9zjs1SkPsJwSX74PI8Dv1fk=;
	b=pyy21WcT2IBvITNv/05zf9wIQVYMNmEfmFCOjoJlqp9Ghken0xr9eqkxVn5tBuz6YKP0Ll
	ytAoOxnbaVe1zjCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E6A5A134C6;
	Tue,  8 Dec 2026 08:09:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:45 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 00/10] ALSA: pcm: oss: Further hardening
Date: Tue,  8 Dec 2026 09:09:27 +0100
Message-ID: <20261208080939.2483722-1-tiwai@suse.de>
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
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.997];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_DN_NONE(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

This is v4 of the recent hardening attempts for PCM OSS, and finally
the size got a bit shrunk, a few patches have been dropped.

v4 addressed a few more issues Sashiko suggested.  Especially, an
open-code exclusive locking is replaced a simple mutex.
The buffer_access refcount isn't taken any longer with this, so most
of complaints were gone.


Takashi

v1: https://lore.kernel.org/20261206132511.2045464-1-tiwai@suse.de
v2: https://lore.kernel.org/20261206173412.2111488-1-tiwai@suse.de
v3: https://lore.kernel.org/20261207152546.2367344-1-tiwai@suse.de

===

Takashi Iwai (10):
  ALSA: pcm: oss: Serialize concurrent reads/writes
  ALSA: pcm: oss: Disallow multiple mmaps
  ALSA: pcm: oss: Prevent mmap while reading/writing
  ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
  ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
  ALSA: pcm: oss: Change runtime->access properly on mmapping
  ALSA: pcm: oss: Unlock temporarily around schedule() in
    snd_pcm_oss_sync1()
  ALSA: pcm: oss: Fix races at preparing substreams
  ALSA: pcm: oss: Temporarily unlock during readv/writev calls
  ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

 include/sound/pcm_oss.h  |   2 +-
 sound/core/oss/pcm_oss.c | 321 +++++++++++++++++++++------------------
 2 files changed, 172 insertions(+), 151 deletions(-)

-- 
2.53.0

