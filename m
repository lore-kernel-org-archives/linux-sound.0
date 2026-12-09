Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804917;
	b=mkSWhlM+sEpVoMiadN/Y4QSYxM1r4k1us6v1fbORblG+IrAzInt8I71mnaQLFRVqjdgm
	 4cICHgpaIPdx7FSwuy7RLkDWQGf/tsTXuCSoRghHccaVn5vm1WOq+QihS3UuaU0z279cn
	 ndZl9LxS3L2JcLid2AdglXP9Mki/IWsehb80Sgx0ZPeEFF6Yo+BPqSlEi1izgtaZtD1/b
	 SDOH4S4+yjOIRPjeWBp5CVFyK9OZNLHaRkpilmn08jRiWz3YA5840S6jkYCLfOaBKXELL
	 oJ2YLDt9eRNiTY1PO2q9oxyqmVVV4QkIXqwe3KIznnffdrYVrtWRBnGGLGhYai1SL/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804917;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=Qdk7jd7JriEpmsl9ZqQPdFXJFww/13r37Bt1KZvsqDY=;
	b=ngBZdfekmjf9N1WAuo0hsgphsQ9zz0DUeYPiXJSirlvzyFfE6ZFC4KHj+J2NMEGcGRxy
	 /aVGIWqoALcvSmnXYZxTdD92bVtiLoVdCoUWXnXQZ/p+VffHA7wMGJ74OwxkhJ3ICvcBf
	 4qXSwSUdZr6YJSiI+Bmi3NAkrKmDbDbFD/SMSpKx2pXVoyz2asFN94aQVp4QbjC63Zvnh
	 t0vouj5iZnsPgvW9WegzR6wAr2bzuaGI0a6wvzQ9VpGweojey1y1vbP8SdSlqA93+Tv77
	 Qmqmc8NlG3iaFTM5sm8IQukNm9NFJt4u3YxmTNfWaNHelkmMpHkVNIOucvDodXu0tNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OAcdZVF3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=o0J68LBr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gNzV04PG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="4y/Dy/jI";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C216606A330;
	Wed,  9 Dec 2026 08:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C216606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OAcdZVF3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=o0J68LBr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gNzV04PG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4y/Dy/jI
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4B25C22501;
	Wed,  9 Dec 2026 08:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804914; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Qdk7jd7JriEpmsl9ZqQPdFXJFww/13r37Bt1KZvsqDY=;
	b=OAcdZVF3YMK9lTXBotNuTZ+ZQTsm7bqW91M1KrvHvPEvcz7ZmyDpFfhUuO8C+kHTVjc41H
	+QyGhWBNxpxewTQBU5BJOjDf0BWMwfxIMNaGjIsdjQG+ussZy2oG5yMYqKbi8n8voUuDoF
	OHLVjjulyrPvDNiY2CivpJ/mDYvyHdw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804914;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Qdk7jd7JriEpmsl9ZqQPdFXJFww/13r37Bt1KZvsqDY=;
	b=o0J68LBrAD4zQM1EnXsxGh4pbmfQ0DcJsM51/Qv/yFAyHzlJCD3hLCmeFSm51PN2wryBcy
	4Gh4aFWHPvwj7qBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=gNzV04PG;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="4y/Dy/jI"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804913; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Qdk7jd7JriEpmsl9ZqQPdFXJFww/13r37Bt1KZvsqDY=;
	b=gNzV04PGDdd/rdpgihTMrjJULzQKVi5uW1TKaUnsdbDajUOxtsckvDmmhVIKEuqhf84kCK
	Seey+5uUKzw/CKN9bYSjFkmnB8bKMVt3j2LetiKmadBX5XhuuoQ/T/fzQ6fKQLcy2KCDsg
	kXWlGyY7IzDKoP6M/QhCDTrk55xiYHI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804913;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Qdk7jd7JriEpmsl9ZqQPdFXJFww/13r37Bt1KZvsqDY=;
	b=4y/Dy/jI4aMdrm4ZRAd2AQfLVKLk0Ep0v/uUMxPEJu3DvHLdXz6L6prg1KOPxQ6/maVA85
	S7tE2ziWn2knO2DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 07BD6134AB;
	Wed,  9 Dec 2026 08:28:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id g/NWNDARGWs2EQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:28:33 +0000
Date: Wed, 09 Dec 2026 09:28:32 +0100
Message-ID: <87ld5yc0y7.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: shyckless@gmail.com
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usx2y: Kill submitted URBs when usb_stream_start() fails
In-Reply-To: <20261207-usx2y-stream-start-v1-1-b1e1d8344ea6@gmail.com>
References: <20261207-usx2y-stream-start-v1-1-b1e1d8344ea6@gmail.com>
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
X-Rspamd-Queue-Id: 4B25C22501
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,ntu.edu.sg:email,suse.de:dkim,hust.edu.cn:email];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Mon, 07 Dec 2026 15:08:24 +0100,
Suyuan Wang via B4 Relay wrote:
> 
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> usb_stream_start() can return an error after it has submitted URBs:
> when a later submission fails, or when the stream does not become
> ready before the timeout. On these paths the submitted URBs and their
> startup completion handlers stay active.
> 
> us122l_start() cleans up a failed start with us122l_stop(), but
> snd_us122l_resume() returns the error without stopping the stream, so
> a failed resume can leave the submitted URBs queued.
> 
> Call usb_stream_stop() on both error paths to kill the submitted URBs
> and go back to the stopped state, as the retry path in the same
> function already does.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 030a07e44129 ("ALSA: Add USB US122L driver")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
