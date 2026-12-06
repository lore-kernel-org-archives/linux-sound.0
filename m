Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578458;
	b=VE/cxTSulEUaEXEuYxrgNpAfme9UfJvxNAZmQqDY7dXGdeij+T3INiGTa105SNMxrSDk
	 gfJwMPOIPU+xbANd0aTsotDSTrIAFvmkembnrasAnwYQtKzxDogPgmWQVPWcFSIHv5Dnr
	 vPSSWJOlXw4yCQYAQCQDTxcOQonGOzOE6uCberj7BxdpL8hnYuso6Q4sB+a+KVBaFmcnH
	 lksvSF4ZSmAV3nJ31LmUGoXiEckzIitscSe7uoeJgNOi1gahcNFa28fJamzm/5tfc7mgl
	 OzEvcvqXQU1x2JbSE3ntUT4loL9ujJMon/P06E2sDKvhMCyP/qchbtuC3bBm7Uo7xTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578458;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=ZwTs2K1FOcnvKXI3LwqbYqq+sVqzY7gjAkHMO2n1qI4=;
	b=NHjE4ruizCDtY7ffGj0AtEAEyeBNm2xfoS3PyKA0eOFVsg8d7jbYzfPMLZTKAzCZL9iW
	 0uq0R6fVy4KZRGFD+ZQ2pp0bgKzwnWQ3qAAMln2CtJGjgq65otyXyxuqrEyU7MER59o1a
	 7LStU7RV2GTvpXa6soeB1Q/gZF/zy4u1P5gwbboyeyLVM1nI35s/lOuRO6mse2/D7I2aT
	 8pdQ9liQhlRjducSYTucbyaQrzsQq/dXf/MdXpGUpCfOpUdci/CgUWeX7cpSbyFVa6TLa
	 qIeGol7rFHfbMpP+gyOtvzrRhPE8cckwOdzU1GtJXD/GlWW+m9xubf1EyCZJ60o8Deg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y8nnfxpB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="2hQ/ux4t";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y8nnfxpB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="2hQ/ux4t";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51597606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51597606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y8nnfxpB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2hQ/ux4t;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y8nnfxpB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2hQ/ux4t
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 436A01FFA7;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=ZwTs2K1FOcnvKXI3LwqbYqq+sVqzY7gjAkHMO2n1qI4=;
	b=Y8nnfxpB7F5n4jtXZWSBupw9LW1HzcCvCHr4y8HND5TrJkejT+ZvG3xGmDn3Ds/8M+IvLG
	QSthEpKscbQQV1/HMfULAKHH3c0ANF3wx18duNxvnCneqVbJSi9I9fvUElw/4bw6Oapdl7
	yhypDUo4c+0X0aBMHjS3cfG0iAK9M2o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=ZwTs2K1FOcnvKXI3LwqbYqq+sVqzY7gjAkHMO2n1qI4=;
	b=2hQ/ux4twpxYvwB8xYFEeSkmZg4aFWJlDYdiaDfQm5tfHZXZeZ/o1SSCnEcQ8r1l1gfnir
	0zOMI9aj4UajGQBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=ZwTs2K1FOcnvKXI3LwqbYqq+sVqzY7gjAkHMO2n1qI4=;
	b=Y8nnfxpB7F5n4jtXZWSBupw9LW1HzcCvCHr4y8HND5TrJkejT+ZvG3xGmDn3Ds/8M+IvLG
	QSthEpKscbQQV1/HMfULAKHH3c0ANF3wx18duNxvnCneqVbJSi9I9fvUElw/4bw6Oapdl7
	yhypDUo4c+0X0aBMHjS3cfG0iAK9M2o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=ZwTs2K1FOcnvKXI3LwqbYqq+sVqzY7gjAkHMO2n1qI4=;
	b=2hQ/ux4twpxYvwB8xYFEeSkmZg4aFWJlDYdiaDfQm5tfHZXZeZ/o1SSCnEcQ8r1l1gfnir
	0zOMI9aj4UajGQBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 091501352B;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 0/7] ALSA: pcm: oss: Further hardening
Date: Sun,  6 Dec 2026 18:34:02 +0100
Message-ID: <20261206173412.2111488-1-tiwai@suse.de>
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
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Here are a few more fixes to harden PCM OSS layer, especially about
the handling of mmaps.  A couple of more patches for covering issues
reported by Sashiko, and some corrections.

v1: https://lore.kernel.org/20261206132511.2045464-1-tiwai@suse.de


Takashi

===

Takashi Iwai (7):
  ALSA: pcm: oss: Disallow multiple mmaps
  ALSA: pcm: oss: Prevent mmap while reading/writing
  ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
  ALSA: pcm: oss: Change runtime->access properly on mmapping
  ALSA: pcm: oss: Fix races at preparing substreams
  ALSA: pcm: oss: Temporarily unlock during readv/writev calls
  ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

 sound/core/oss/pcm_oss.c | 236 ++++++++++++++++++---------------------
 1 file changed, 108 insertions(+), 128 deletions(-)

-- 
2.53.0

