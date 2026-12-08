Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719131;
	b=j91BQAeaZ6TisaYfx+W/pYJloTnix2xTTS/fbz9Be8T6zJM1wfqrTYrMnQJR3KHH7abZ
	 LJlflcY7GmL3loV1sulyaKZ4y4Jgg/ik8Uzw3Ha3ysP3yJx9qagtUK2nELg6zTIZPxvvp
	 oYqUMeu3NV457noIfleupdosGucNGe2iw/d+XJg2DOFUcyzJLcf1nLD4chFogDEEsbR25
	 21F1Xbb9AZrTA+GjLT2zNI1xPCDVJkGs7eo6ZKkCXkd5nbRfqtNzDhW9e4YOzThIBEKxb
	 tUzQWNikr9R2cW/55CVU/02+W7S1yygboBtYl/EedI2CrSQwmz/nvyQvN4zGE6h2iQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719131;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=mWWiS8NG5uKAfQxv/6BcnrYbQ/I26pXVQJIZAAUz3s4=;
	b=2y/d8org8K1fLHY7jTUS8AbXcmOUKMGqWM6lloHn16nl0Ip3aV3NJsID6CFgsoWSuutn
	 2bVAnBPa4Qafl5fnJ4h5lYOLcGb2JEnn9Nh8wjKE/nWb6pwiyy4xxABYjvS9P4+QJQ4n5
	 A+TkAK1hwdNlHZDmLfxSiso8ECOJZmwOIbtNkIm+H+Dh2C6Yp/VMpE4Ui1zQHY6J5wZYd
	 MfcJXyQ1muwNf1d+fD5spotgrilVr4rrgocfkknHtFvMTVELqYy5e6EWoVs2BKoNYBBzB
	 VomDNlNygwZWs/tKZ2xqsxM59jkIKaif9dtTJXdPYXGHkS8Bge1MhG3k8oAk7txFIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jrRJHuCx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=080M6pOt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jrRJHuCx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=080M6pOt;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F6F606A687
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F6F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jrRJHuCx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=080M6pOt;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jrRJHuCx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=080M6pOt
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 17BBC1F8B9;
	Tue,  8 Dec 2026 08:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719129; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mWWiS8NG5uKAfQxv/6BcnrYbQ/I26pXVQJIZAAUz3s4=;
	b=jrRJHuCxg+bl34Qma4cohavWqW+BjO4h9aGoSldm8CAeHcrNgqo7uozhfn+fdUhwrIr/Bj
	QT37UEkXXTiaDdNAV4DxxGmngysuJnJt4DgmAxZbcCI142J78evgGY6J3BoOUOBC0CRVcX
	Y7E5ZHk/UsB7+GI9RQLUr+YbhFDVUGY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719129;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mWWiS8NG5uKAfQxv/6BcnrYbQ/I26pXVQJIZAAUz3s4=;
	b=080M6pOthbWpJnU7uDzjqfdARC1l6EJNjZ/MY/6v6XLmV7tyyBj+o/MVAelBsSWI45ZNBE
	5RqQhecZyXryUYDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719129; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mWWiS8NG5uKAfQxv/6BcnrYbQ/I26pXVQJIZAAUz3s4=;
	b=jrRJHuCxg+bl34Qma4cohavWqW+BjO4h9aGoSldm8CAeHcrNgqo7uozhfn+fdUhwrIr/Bj
	QT37UEkXXTiaDdNAV4DxxGmngysuJnJt4DgmAxZbcCI142J78evgGY6J3BoOUOBC0CRVcX
	Y7E5ZHk/UsB7+GI9RQLUr+YbhFDVUGY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719129;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mWWiS8NG5uKAfQxv/6BcnrYbQ/I26pXVQJIZAAUz3s4=;
	b=080M6pOthbWpJnU7uDzjqfdARC1l6EJNjZ/MY/6v6XLmV7tyyBj+o/MVAelBsSWI45ZNBE
	5RqQhecZyXryUYDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C8612134C6;
	Tue,  8 Dec 2026 08:38:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 21p/JxjCF2t4LwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:38:48 +0000
Date: Tue, 08 Dec 2026 09:38:48 +0100
Message-ID: <87fqw8p3on.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hsinyi Chien <suzu1dev@gmail.com>
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 0/2] ALSA: hda/realtek: Fix headphone jack pop on ASUS GU605C
In-Reply-To: <20261207143539.19750-1-suzu1dev@gmail.com>
References: <20261207143539.19750-1-suzu1dev@gmail.com>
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
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_THREE(0.00)[4];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Mon, 07 Dec 2026 15:35:37 +0100,
Hsinyi Chien wrote:
> 
> v1 put the GU605CX on the power-save deny-list:
> 
>   [RFC PATCH] ALSA: hda/intel: Disable power saving on ASUS GU605CX
> 
> Takashi pointed out that the deny-list is a last resort and that a
> codec quirk is usually the better fix. That is the case here. The
> pop comes from the headphone pin control write in alc225_shutup(),
> not from D3.
> 
> Changes since v2:
>   - Patch 1: add the Fixes tag that the Sashiko review pointed out
>     and Takashi asked for, and the history behind it. No code change.
>   - Rebase onto the current for-linus.
> 
> Changes since v1:
>   - Drop the deny-list entry and its DMI match.
>   - Patch 1 makes alc225_shutup() honor no_shutup_pins, as the other
>     shutup functions do.
>   - Patch 2 sets the flag for SSID 1043:1034.
>   - Use my real name in From and Signed-off-by.
> 
> Patch 1 also changes other machines that already set no_shutup_pins.
> Its changelog has the details. If that is not acceptable, I can keep
> the change local to this model.
> 
> Tests on the GU605CX. Unless noted, iLoud Micro Monitor powered
> speakers are on the 3.5 mm jack. Each run plays a 1 s tone with
> power_save=10, waits for the codec to runtime-suspend, and records
> whether I heard a pop:
> 
>   7.2.15 distro kernel, default            pop     2/2
>   7.2.15, hint "shutup = no"               no pop  2/2
>   7.2.15, power_save_controller=N          pop     2/2
>   7.3.4 Arch kernel, stock alc269 module   pop     2/2
>   7.3.4, alc269 module with both patches   no pop  2/2
>   same, with headphones on the jack        no pop  2/2
> 
> The hda trace events were recorded for every run. The stock module
> writes SET_PIN_WIDGET_CONTROL 0 to pin 0x21 twice at suspend. The
> patched module still sends the coef 0x4a toggle, the HP amp mute,
> EAPD off and D3, and no pin control write.
> 
> Replaying the alc225_shutup() verbs through hwdep on 7.2.15, with the
> codec kept in D0:
> 
>   full sequence                            pop     2/2
>   without the pin control write on 0x21    no pop  2/2
>   without the coef 0x4a toggle             pop     2/2
>   without the HP amp mute                  pop     1/2
> 
> Shutdown and reboot pop with the stock module. One shutdown with the
> patched module did not pop. The shutdown checks were not traced.
> 
> Limits of the testing:
>   - The patched module was built from the v7.3.4-arch1 source plus
>     the same change as these two patches. On this base the series is
>     only compile tested.
>   - Headphones were only tested with the patched module. I do not
>     know whether they pop without the patches.
>   - Not tested: internal speakers, switching between the internal
>     speakers and the jack, system suspend and resume, and every
>     other machine that patch 1 affects.
> 
> Tool use: v1 was prepared with OpenAI Codex. For v2 an LLM coding
> assistant (Anthropic Claude) wrote the two test scripts, read the
> traces, and drafted the patches, the changelogs and this letter,
> starting from my request to try a codec-side fix. I ran every
> listening test myself and reviewed the result.
> 
> Hsinyi Chien (2):
>   ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
>   ALSA: hda/realtek: Fix headphone jack pop on ASUS GU605C

Applied to for-next branch.  Thanks.


Takashi
