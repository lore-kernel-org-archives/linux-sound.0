Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657154;
	b=aQSR0BBAUKqhf8hXNtGbP4IIrxVJ1g+/b5njI7EI3omEgdOg8TBt/wvymkCgugPNBq4c
	 cY0pq0C0mb1XV5ZiDaW1cymnpefEmNtwP3s45uJGD+27J/WvvpdUdoAeIl8lJgrPKw4sa
	 83xlkkn2QQxer7Zw8s4W9YTZlmeF4oOYyN1hExbVpeKO5n51i1krG6tsPQWcmkNUDqfPS
	 rrLOkSRfK+yCw4kM1GKXSGoO0FFEZSYsWVJbtCsmZr8gdoOTaii1iiTyP3R3kb9ie9Pbb
	 X5Osou/s3B8q2WWtsdw1fEb6imXjY0EQlTUMiVmsidT4ive7wHwWEG0RJjBV6apY+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657154;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=OfCLRbk9QRBJ86QTGb/bMA2lkGAnurtnQHIufFWtRl4=;
	b=wFLG20bmvRpW2Yu+RjQz/N1dyd1JgkdCJsoz/9pY0Sxe1OEioSq0jvFxOYqyMRnc8Lei
	 ufxsUUIzJqc4/7ddebDF54sxk3HVemm3Vm+78Mr2HAGxbqSEoQdBz4iNhJ/iXg9mrmrTP
	 3Oef1YadW6ItnPXEdB7pMxL8zjq7UtvkWFVX2uOUgkmr/KtFofRId44Bn0IDN5bhMABoJ
	 YLgMwlaf2WUiqBiPi7wKnKa5+egbN3dbexGp30VUnBpeo2tMlsm308pcQgqYNjpEobQzW
	 DqvZ1xBLOMwyLP+vJgvtn8Hcy9o3GcEH3e1+iPELcD7K9aKn33tyW2RnN3vdsA/j7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oDdS7MJk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="W/U406h3";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S455WfnE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=noD74dyo;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B00606A692
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B00606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oDdS7MJk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W/U406h3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S455WfnE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=noD74dyo
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4C244380EA;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OfCLRbk9QRBJ86QTGb/bMA2lkGAnurtnQHIufFWtRl4=;
	b=oDdS7MJkRcYL+NIufZdKeCo2oFn0LIOCTBkkA2BDE1Ijca+HAs6EB1mPjpglGHOcW8596c
	SEvyC/zPZt1E5+NS9mbVFEwzU2p5nZwyY8su8EmN7krrD97KDiWutemSsut9uTOlq1Ly2H
	DqHx4pV2kQLtfoVpRL7pcVAk7B35JQA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OfCLRbk9QRBJ86QTGb/bMA2lkGAnurtnQHIufFWtRl4=;
	b=W/U406h3s0RPIGNo+MNV4juFlry0s1l6E3XUJZclWUZPTrOuMySrslrlcdN2tuzS3v08s9
	RInk5EcUFQCwtjBw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=S455WfnE;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=noD74dyo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657148; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OfCLRbk9QRBJ86QTGb/bMA2lkGAnurtnQHIufFWtRl4=;
	b=S455WfnEt7WDVnkdczn/M9hAL3PmU7b9qujVGjTK27lMLspLtr/TdlKfDNnu5h5KoWtB6F
	LuSPemP43jcrfYjsrSaZWL5SU6DQXjUN9htNiFLhwF5zCAXgKQqdLlaxxC0yJSRN0EdEc7
	mlrC8JCFHoRWvAF58hKtdzMe/IgvIec=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657148;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=OfCLRbk9QRBJ86QTGb/bMA2lkGAnurtnQHIufFWtRl4=;
	b=noD74dyo6EPEipx3mr2PQv5HHeRspgg2jlRcmLZcwiMjiD9MiBodx97yYudhmQ+/17G665
	3SnLLQplwRcLQLAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 12539137AC;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:48 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 00/12] ALSA: pcm: oss: Further hardening
Date: Mon,  7 Dec 2026 16:25:28 +0100
Message-ID: <20261207152546.2367344-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 4C244380EA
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

So, this series is continously growing.  No wonder, it's a typical
phenomenon nowadays :)

v3 addressed a few issues Sashiko pointed out, and above all, it put a
radical hardening to serialize the concurrent reads/writes at the
beginning of the series.  This will avoid the lots of remaining
pitfalls about the partial buffer access.


Takashi

v1: https://lore.kernel.org/20261206132511.2045464-1-tiwai@suse.de
v2: https://lore.kernel.org/20261206173412.2111488-1-tiwai@suse.de

===

Takashi Iwai (12):
  ALSA: pcm: oss: Fix potential race between mmap and read/write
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
  ALSA: pcm: oss: Take buffer access lock before temporary unlocks
  ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

 include/sound/pcm_oss.h  |   3 +
 sound/core/oss/pcm_oss.c | 351 +++++++++++++++++++++++----------------
 2 files changed, 214 insertions(+), 140 deletions(-)

-- 
2.53.0

