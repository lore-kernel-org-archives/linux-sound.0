Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661340;
	b=CIRdLAIaGifI0ByTLz5fC0vf6ujkTjLyLpDAQArnUuMf8B3W9O88ds22m+qvST5/bE6o
	 Hiy++xtJSC1EpkoNaLQYdWqdT3vPlyAcujsbP0jyFHvzMG6hOAvym4fFZ74wIkz9EBYSB
	 r9tQBCfmSNr86QjxclwLYoe+Fzmy3iOaL88n8qef96YtUlCGjlvRzxiNxvA02M2tvVs9T
	 s6OFb83M9p3UrWURi2pKiSUsn1MRypHRkcxnsn7ayEjpey6+5fVtKhbbydH0R/AH0bya2
	 uOb1l3a/+/xX26MAQn44XArlTdFCLpIB+sUnBrTSKNmP2+OArLbva7fmMJi/qlfDHYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661340;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=MMWSevMlecGcnwc6U76J6Q52/0PJ99k5in03sKFa2VI=;
	b=ukfJHsXtMD99ma3SDiStwCe2avg8xdwlo2X2gTeDeNHBYmX+n7IVvjtTXE0OQ4L4Vwgo
	 iuZHD/zRHSE3F2ZKwEO6LSkEuaEyG5CFHuNrRGJHDPFe9Hsa/IHHv3YjXIHHu8NLchBQI
	 q6mW4Em5xOSDJroy6ACUfFS1Z2Xct5Db5XHTdevY3H8VCNLVYm9DnFtsShHFNPUCSut3a
	 0s5dA2jfh3KUTwRc0E2/iRWC2h/NG6MDxxcl9/GtmXfvQxA14JLoXmVtloDil3xGR+1vo
	 3wEaovz/xed/VQuS0DC8UOC+huyTvIu5MhejCSymCs4Ju3dSnmErgHjzf8edDxw4Fcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k0lgo4sD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKJsZg2u;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k0lgo4sD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKJsZg2u;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688C2606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k0lgo4sD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKJsZg2u;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k0lgo4sD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AKJsZg2u
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9AAAF3841C;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MMWSevMlecGcnwc6U76J6Q52/0PJ99k5in03sKFa2VI=;
	b=k0lgo4sDxdU5s0/vSrvsocTwAAQxorJZ2d2lXBgZebIBrxe1ftkS9or8CK0P3Sz2gvJSIU
	M3yk+h5lYU/ci80ShB5lZmO14YEDRjeXIJqoVGnr1wOdWKmHCem0ICHwjUs3QhabD5gBO+
	BtbL1H7kWljMnx0oRFpMiwNwEcnWuSk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MMWSevMlecGcnwc6U76J6Q52/0PJ99k5in03sKFa2VI=;
	b=AKJsZg2ump2YQdoOVGPLzk0ES8f2TQzEcaaqKNmOKI8ePprmD55s9AtizM3xBRbNq9oY+P
	YZjiAOB/4LTXgQBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=k0lgo4sD;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=AKJsZg2u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MMWSevMlecGcnwc6U76J6Q52/0PJ99k5in03sKFa2VI=;
	b=k0lgo4sDxdU5s0/vSrvsocTwAAQxorJZ2d2lXBgZebIBrxe1ftkS9or8CK0P3Sz2gvJSIU
	M3yk+h5lYU/ci80ShB5lZmO14YEDRjeXIJqoVGnr1wOdWKmHCem0ICHwjUs3QhabD5gBO+
	BtbL1H7kWljMnx0oRFpMiwNwEcnWuSk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MMWSevMlecGcnwc6U76J6Q52/0PJ99k5in03sKFa2VI=;
	b=AKJsZg2ump2YQdoOVGPLzk0ES8f2TQzEcaaqKNmOKI8ePprmD55s9AtizM3xBRbNq9oY+P
	YZjiAOB/4LTXgQBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3CA5613736;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fpzqMFjgFmtNawAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 16:35:37 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 2/5] ALSA: emu8000: Fix potential UAF at unbinding
Date: Mon,  7 Dec 2026 17:35:29 +0100
Message-ID: <20261207163534.2395807-3-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207163534.2395807-1-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 9AAAF3841C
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

The emu8000-synth driver can be arbitrarily unbound, and the lack of
synchronization may lead to a UAF when the synth PCM is still opened.
Use the new snd_device_free_sync() for assuring that all files are
closed before the removal.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/isa/sb/emu8000_synth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/isa/sb/emu8000_synth.c b/sound/isa/sb/emu8000_synth.c
index 3414c6d0695f..fbbc3589bc13 100644
--- a/sound/isa/sb/emu8000_synth.c
+++ b/sound/isa/sb/emu8000_synth.c
@@ -89,7 +89,7 @@ static void snd_emu8000_remove(struct snd_seq_device *dev)
 
 	hw = dev->driver_data;
 	if (hw->pcm)
-		snd_device_free(dev->card, hw->pcm);
+		snd_device_free_sync(dev->card, hw->pcm);
 	snd_emux_free(hw->emu);
 	snd_util_memhdr_free(hw->memhdr);
 	hw->emu = NULL;
-- 
2.53.0

