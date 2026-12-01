Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120590;
	b=TMp9a8fGqBpj/wJXZqgHT9OictTx2rraZTlCb49inv06dk/2tfmk9vk0kfVGEocJLjpD
	 bT2tk6CnEIgepZ2QsZPftiCciYsavuIx7fsDzgtr/xKRpLPeMgP53o4NihEHooZe+IXRt
	 icsRQ+sh2wM55xLFHNCu7pkaAIBpbhoIn9YIgqmwf3XOL5A+xEewDDqDBrrCEAeh556SN
	 v7oTGRz+YxdMpRO3O/Qhc7WfSN1ozpyWpO7bdoov2Vg0yALCHU1RC0x/ktfrcZHieeWac
	 omvcLDtJ/vuW8Ix+GXjjgFuMtAN1s23N9q3CU7WOzk/XRS2jsDbs2j4+PD2zp07YL1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120590;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=KkrrdELNMlaJtF/Fe977OnZimwcv+eyP57XSV7p1EUE=;
	b=E6Ll0/j/NqFj2zj3YngcjtAPOQIkRy+hzd2ydbJxRoeOcZt4XGoX2vBhHMZhplaRRGV/
	 5ep6o6a7KrPNepoCs9twfTtSLu0ZafsT9IwX9pdb2WJNR7WpCD8DnaTK7DJxa4u+wwkDa
	 8nQTFZFgECPtFV2wCQSaEdphUeVEPIaEPGjZDGbGhdvQ0jjBtoIVMsXp/ixH1IDG2A/2N
	 PtKwDetRe8wZpnb5cwlqWNBCuyNp0gVwWHUDnxz07JCaElwHH6NeVjTY5RVkPONnvVrTy
	 E3KYe/Jbrprrqw6ntCi7T7+Vt8NXnWYOQ1lVmQQJMNfqTUUOjOaz0bJu7Sx46R4Wy3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=an1kjvEs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h7YcwjgQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=an1kjvEs;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h7YcwjgQ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6D9606A329;
	Tue,  1 Dec 2026 10:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6D9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=an1kjvEs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h7YcwjgQ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=an1kjvEs;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h7YcwjgQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B871A1F38C;
	Tue,  1 Dec 2026 10:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KkrrdELNMlaJtF/Fe977OnZimwcv+eyP57XSV7p1EUE=;
	b=an1kjvEsyqtpFklprB+51T15n50IQ3bivo3nkpExWEaTTEuBuWCk73uFw7Ynrdz84FHUBf
	M/u0KEJGlQBqwqWMx5+Wgj64grE7sikk0Hm4F3MvJPwX0hOEo7kkCb8kUmQ0hyy5kuKbSb
	M+hPPwaAdcbghvE42ZHgsCowrHfrVQQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120587;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KkrrdELNMlaJtF/Fe977OnZimwcv+eyP57XSV7p1EUE=;
	b=h7YcwjgQttfX2vWBIV+IFAY/4AK3wtt8I33aKOG6vnKVq0B5/SKsRxi9flKUc/7xkAamUf
	J/GSGd9LMSF2QcDw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=an1kjvEs;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=h7YcwjgQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KkrrdELNMlaJtF/Fe977OnZimwcv+eyP57XSV7p1EUE=;
	b=an1kjvEsyqtpFklprB+51T15n50IQ3bivo3nkpExWEaTTEuBuWCk73uFw7Ynrdz84FHUBf
	M/u0KEJGlQBqwqWMx5+Wgj64grE7sikk0Hm4F3MvJPwX0hOEo7kkCb8kUmQ0hyy5kuKbSb
	M+hPPwaAdcbghvE42ZHgsCowrHfrVQQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120587;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KkrrdELNMlaJtF/Fe977OnZimwcv+eyP57XSV7p1EUE=;
	b=h7YcwjgQttfX2vWBIV+IFAY/4AK3wtt8I33aKOG6vnKVq0B5/SKsRxi9flKUc/7xkAamUf
	J/GSGd9LMSF2QcDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 86398134E9;
	Tue,  1 Dec 2026 10:23:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /ZjjGQugDmt8SQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 10:23:07 +0000
Date: Tue, 01 Dec 2026 11:23:03 +0100
Message-ID: <87o6b5z4e0.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH 0/2] ALSA: 6fire: avoid resubmitting an active URB
In-Reply-To: <20261123084846.7700-1-25031212351@stu.xidian.edu.cn>
References: <20261123084846.7700-1-25031212351@stu.xidian.edu.cn>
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
X-Rspamd-Queue-Id: B871A1F38C
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Mon, 23 Nov 2026 09:48:44 +0100,
YuanZhe Liu wrote:
> 
> The 6fire driver submits URBs from callbacks that do not own them, and the
> USB core complains when the URB is still queued:
> 
>   URB 000000003ec29e65 submitted while active
>   WARNING: drivers/usb/core/urb.c:379 at usb_submit_urb
> 
> There are two independent paths.  The MIDI output resubmits rt->out_urb
> after the stream was stopped while the previous transfer was still in
> flight, and the PCM capture handler unconditionally resubmits the
> playback URB paired with the capture URB that has just completed.
> 
> Both patches make the driver check whether the URB is still queued, as
> sound/usb/midi.c does with active_urbs, and leave the data to the
> completion handler instead of submitting an active URB.
> 
> 
> YuanZhe Liu (2):
>   ALSA: 6fire: Don't resubmit an active MIDI URB
>   ALSA: 6fire: Don't resubmit an active PCM out URB

There was some suggestion from Sashiko.  Could you verify?


thanks,

Takashi
