Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661340;
	b=x7Qu67Ltt6hoc9TnTV3a43bdEf0eIoR8D4qe6UOoO8mV43FUskX6eVRqN9IuQfS5G68+
	 T6kEQli7TbYCThuegGVukzI9EM60E5raXuvuPBpOQMnTjQRf7gOmvwiiI59vlxKPJg5Ds
	 fYkFPCAHBJliTZXZ2Jz0iLLFONPxW1ulqMahqYEz1xLHirO09voQnmAQDS6yBNSLMYnd1
	 6EMZ6NhH7st9E70uCv4/k11XAZmMQsv23dFscWpFZefio4TyqcK5JwBY8mKHNjDeld+jv
	 y20qQisvU6cXHChMD/ScjFEYBZ5zfWQFSVGAod7Xwc1L5o1GtHWnB+5BB9KkzSqNH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661340;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=otm0dciX2okKJZEcQZd1kI/qfy2KtA0nbc9CG5OwYpU=;
	b=cQ88XXW4jL1mUsTNhV6zprq5Uhm26X3JycKtZPmy+PhjHRlMEhMqlGuh+e4afb3odcSU
	 HswSBFC9gxduGHqIKmZ9HeO7VNqt0vefbIAlGox39i1mbet2EQNEV++8eHkoasYcJqfkZ
	 JHM77q0H32e/pZpcGMrEekuZxnbAsB8Xkrqz2AjUTLEOSnnSFB5ZGzInDq92dgreRb34+
	 el4nJ8wis4VzTpV47UFUCI1bBOsd9xnV1hG570zdNxH4AURtXcp61j+4VlwISKKoTdwWX
	 uW+SQpgvCKyVYho0ObT7n1vz0w+qOAxcinSbHFmUbsOMLCJB1gL3wZ3g5zDsgWy0yaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="mQt/9Yex";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UfTmDrKb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="mQt/9Yex";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UfTmDrKb;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E985606A322
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E985606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mQt/9Yex;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UfTmDrKb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mQt/9Yex;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UfTmDrKb
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id F026D38459;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661338; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=otm0dciX2okKJZEcQZd1kI/qfy2KtA0nbc9CG5OwYpU=;
	b=mQt/9YexSj9sSS0flhMWiHLYDQSiF3juYOfZzoyYO24ovVo0l4mUdJYF+j0YHMyLIhAh32
	XZQWYAQA1i+pAc/0tegT5/TW9xOgPMuhBFJWGoN96GvgC711irpiFy1eh0yROroFPxLZ6I
	SCJeDlM4w9gd68I2hKXxrdRL1p1h+YA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661338;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=otm0dciX2okKJZEcQZd1kI/qfy2KtA0nbc9CG5OwYpU=;
	b=UfTmDrKbGjCIBvay8VJUBVZEtwVB6z/Kfbjl6BL3GAD4+KCGQlZntLlX0qUqzyYjVggG7Q
	LmE0+ZGT8Yif7dDQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661338; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=otm0dciX2okKJZEcQZd1kI/qfy2KtA0nbc9CG5OwYpU=;
	b=mQt/9YexSj9sSS0flhMWiHLYDQSiF3juYOfZzoyYO24ovVo0l4mUdJYF+j0YHMyLIhAh32
	XZQWYAQA1i+pAc/0tegT5/TW9xOgPMuhBFJWGoN96GvgC711irpiFy1eh0yROroFPxLZ6I
	SCJeDlM4w9gd68I2hKXxrdRL1p1h+YA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661338;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=otm0dciX2okKJZEcQZd1kI/qfy2KtA0nbc9CG5OwYpU=;
	b=UfTmDrKbGjCIBvay8VJUBVZEtwVB6z/Kfbjl6BL3GAD4+KCGQlZntLlX0qUqzyYjVggG7Q
	LmE0+ZGT8Yif7dDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7885F1352B;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fpzqMFjgFmtNawAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 16:35:37 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 4/5] ALSA: hda: Use snd_device_free_sync()
Date: Mon,  7 Dec 2026 17:35:31 +0100
Message-ID: <20261207163534.2395807-5-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

The HD-audio codec driver may be arbitrarily unbound, and the lack of
synchronization may lead to a UAF.  Use the new snd_device_free_sync()
as an easy workaround.

Note that this would unlikely cover all corner cases, so it's just a
bit of more hardening.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/hda/common/codec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index 0470f4e085f7..3e2f58f062ca 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -744,7 +744,7 @@ static void codec_release_pcms(struct hda_codec *codec)
 	list_for_each_entry_safe(pcm, n, &codec->pcm_list_head, list) {
 		list_del(&pcm->list);
 		if (pcm->pcm)
-			snd_device_free(pcm->codec->card, pcm->pcm);
+			snd_device_free_sync(pcm->codec->card, pcm->pcm);
 		clear_bit(pcm->device, pcm->codec->bus->pcm_dev_bits);
 		kfree(pcm->name);
 		kfree(pcm);
-- 
2.53.0

