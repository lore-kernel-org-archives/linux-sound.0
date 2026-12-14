Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233067;
	b=4ak/fKMGB/v7vNrH52yL0LTTR5mITcMlX95FFBItZSErwGqUS7LBBrNtj5X0blhbfJJL
	 bpNa1hmc02FR1I8OKRgYgAdoNUgBVngfAgwbPgp9ii0OkAY1kknByWd2X9jM8CgrkCUfI
	 nA73xz7MWG4ru/vFcLFjE8epJsR9v9i2bMsE5cSLkqdwXQDUGgv4AkXznM6kUmQhmKdvs
	 JrZTJHoZjlWTfE2yqDh0ldm8Kfrt+86DquHqv4SXPNauJiT42jWneUsjWnefqaS8SaV9a
	 aSL6/3OSBURqSQdR6QM1MrbtWuA6ovn8/3XLmdrCxksAXjjX/MFXEXXbZWyUGBpmTJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233067;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=qEa4WnuH51ac4w8B6qb5U+SwqkfT1aO/0VFZimqyDjE=;
	b=rklcsVBrffG9lKJ8M6joZnDvq9wTI4V6vJPl+miaKXCjw3OG44THCbPjmckAzZDFFHmq
	 ROolUvv98P498Dpv89zXwJ6oHNk/N4CBd9YtSkzhxJtxWgQQ0XvPKePvthHojFvx+RvdG
	 Sm99L93dbiXiP4FI4oMkpyMgruEbdudU1f/N/TPkFNbVP8Am5olPcYoIIw8cnBMDpTemt
	 V8K1qD+U2Ow+PLITU+zqZEUiGACQxPY0UZtR4DQH5kDpmU9dFPiLPBYO1DVD23TI9isEY
	 nTDfuywf65mLOJz7kEzKniMZ7Irbt0jizQluUCVnmSUMF7s8HcU4+kUnX9dWqOyH16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TfGEZvET;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fLD59lzf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TfGEZvET;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fLD59lzf;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE34606A331;
	Mon, 14 Dec 2026 07:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE34606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TfGEZvET;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fLD59lzf;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TfGEZvET;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fLD59lzf
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 056C522427;
	Mon, 14 Dec 2026 07:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797233063; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qEa4WnuH51ac4w8B6qb5U+SwqkfT1aO/0VFZimqyDjE=;
	b=TfGEZvETsvm1x6XnN4+amctAC8tGE5BfrzqH22FNQsc6kGP+y2V9YHZi1K6gFbtoAdenxS
	+wGuGROR6RgcmSHjkSzwIFZ56AU9q3urnXM6x5jGzeMkxXGqAz31pE73pcJ4IMif6HbOkg
	xZ4ugfemxWVw0RBgAzXTIjuO4aal+iI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797233063;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qEa4WnuH51ac4w8B6qb5U+SwqkfT1aO/0VFZimqyDjE=;
	b=fLD59lzfzTiG2ZtMUYThVxCAE0k8e5mEP2IO7TJR1UiNeLW5V9DWE4+bOkLQVnyR9AeVu8
	vMUQ4aMdle4XGeBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TfGEZvET;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=fLD59lzf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797233063; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qEa4WnuH51ac4w8B6qb5U+SwqkfT1aO/0VFZimqyDjE=;
	b=TfGEZvETsvm1x6XnN4+amctAC8tGE5BfrzqH22FNQsc6kGP+y2V9YHZi1K6gFbtoAdenxS
	+wGuGROR6RgcmSHjkSzwIFZ56AU9q3urnXM6x5jGzeMkxXGqAz31pE73pcJ4IMif6HbOkg
	xZ4ugfemxWVw0RBgAzXTIjuO4aal+iI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797233063;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qEa4WnuH51ac4w8B6qb5U+SwqkfT1aO/0VFZimqyDjE=;
	b=fLD59lzfzTiG2ZtMUYThVxCAE0k8e5mEP2IO7TJR1UiNeLW5V9DWE4+bOkLQVnyR9AeVu8
	vMUQ4aMdle4XGeBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A621C13353;
	Mon, 14 Dec 2026 07:24:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Z0W7HqaZH2vtVwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 07:24:22 +0000
Date: Mon, 14 Dec 2026 08:24:22 +0100
Message-ID: <87mrq8uxy1.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: J Sangster <jdsangster24@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/ca0132: Report the front headphone jack after a plug event
In-Reply-To: <20261213171426.206377-1-jdsangster24@gmail.com>
References: <20261213164849.158186-1-jdsangster24@gmail.com>
	<20261213171426.206377-1-jdsangster24@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,gmail.com,vger.kernel.org];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 056C522427
X-Spam-Flag: NO

On Sun, 13 Dec 2026 18:14:26 +0100,
J Sangster wrote:
> 
> Hi Takashi,
> 
> The Sashiko review of v2 has a point about block_report, and I'd like
> your opinion on how to handle it.
> 
> jack_dirty and block_report share a bitfield word in struct hda_jack_tbl,
> and nothing locks them. If a new unsol event for a jack comes in just
> while ca0132_unsol_hp_delayed() clears block_report on that jack, the
> write can undo jack_dirty = 1 and the event gets lost until the next
> plug. v2 makes that window smaller but doesn't close it.
> 
> It isn't new: the rear headphone jack has the same race without my
> patch, and cm9825 uses block_report in the same way. With the patch, the
> front jack has it too, but without the patch the front jack stops
> reporting after its first event.
> 
> My idea is to take block_report out of the bitfield in hda_jack.h and
> make it a separate bool, so that the two can't overwrite each other.
> 
> Would you prefer:
> 
>  1) v2 as it is, and the hda_jack.h change as a separate patch later, or
>  2) a v3 series with the hda_jack.h change first?
> 
> Or would you rather solve it another way, e.g. with a lock in the common
> jack code?
> 
> The second point of the review (the other jack may be reported before
> its 500 ms are over) looks harmless to me, as the delayed work runs
> again for that event and sets the output then.

Please just submit v3 as a whole series.


thanks,

Takashi
