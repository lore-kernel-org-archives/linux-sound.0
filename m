Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735710;
	b=2GEr5DDbVArK23ULadfCo7p7EeIhUSPiXSw2vRuM11UD9DX4hUL9yBYEd4Qrqw2kQ5ry
	 J8e/g1T/6BsjWFYhAMy+uaWimF1M9xcRgxQdeXJznEMeAtTOOEpgVJHjTwORgvn6IXT01
	 Ftao0VtOkr6Xi+XtZqYdCrobp1isLOpqGzXYPFCjgIPkDpeB1q8vWmTkDtayhrTYvBk+F
	 Yg9j8a6Pyb+oTtwOm0KfElTWnJZntcXoffLEkDiQVZPuXbnD3t+DXHkDM7EsLhQBhSWtd
	 J/O9+y8Y9NO9Lg1iqwNLdSpMIYxr9OoF/CJ1TGx6WlNej74r/+OxANvRagiA06zpjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735710;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=PsBC9ybVqJJiq4pmZQL3yzRhRE4hrU9bHJOlxSgh1mU=;
	b=R38qEUVvq+TJLQmEtxKhc90H4DN6XuYLaEdVkK5MrEb4m0EAdYMBAADUhDD2GyvNq4vd
	 HBZUl06O/JYCjdmKXRm3ZiaRhWRsIas2Mj/fiC2onfInua2l5SHMtifjVDGH1bgZ96glQ
	 V2CR1F7DOLXDdXY2/TCpPQISLlxUsy+d19ayUcvoO5Tw9vXk1UHcIPQiUTgUosVG2jq0t
	 UJHUaihamFI2o1mKPu5rzJenfc5MfH5GzGlK2HSlXOZiQ+qlwGzxKD2l7Xl9kkR10ev+P
	 LQmUYZHPVZcGnW4Dk9nnpMmONR1xDejJVTmO4mVBE0J7a8fi7WFg54ysquxh2hDOxmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ngNr4KqJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZUCrLJco;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=usgcDcMp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="cD8oL/CN";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404E9606A32F;
	Tue,  8 Dec 2026 13:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ngNr4KqJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZUCrLJco;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=usgcDcMp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cD8oL/CN
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 318B31F889;
	Tue,  8 Dec 2026 13:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796735708; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PsBC9ybVqJJiq4pmZQL3yzRhRE4hrU9bHJOlxSgh1mU=;
	b=ngNr4KqJgdc0f54y87+fOgZlDAI+UcvLybDZhiKJtQRbzdNjpInZHdb5dOKkWegYbdFAKR
	FnpHiJrnc0OJaozS0Mis+lBpZNl1XGgD9wR/lEoNv/p7CzX0w9AyiiuHhekOeArlnYFUtM
	tMWpSEzUS87ZrolXc7VnFL3Z1WSEfrY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796735708;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PsBC9ybVqJJiq4pmZQL3yzRhRE4hrU9bHJOlxSgh1mU=;
	b=ZUCrLJcoTK67V/QPvOxBEGVJUcSLeCC8bRd9moDi1UftgJcouJByEoTS8TaEAi3bTs+Z90
	nPRlEuJqmMm/IvBA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=usgcDcMp;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="cD8oL/CN"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796735707; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PsBC9ybVqJJiq4pmZQL3yzRhRE4hrU9bHJOlxSgh1mU=;
	b=usgcDcMpBA3Qsk+oOO5UX9jNGBw50btXa0Lm9MxYeIH8YCzrFjrG3vNQmU14De2n6FPz0j
	qUqJvhtigDY9eRDIv0Y6gz2dV0rslrrenqO6MQzbnYSbUrsla7hjQAlm+odr+S1beQ+2OH
	/tkfw9aJXw2Q4qiKhF2BOGvEecxesu0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796735707;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PsBC9ybVqJJiq4pmZQL3yzRhRE4hrU9bHJOlxSgh1mU=;
	b=cD8oL/CNv9ixoURSj1FLbimxCu0Mhsp/m0OpCIT0yNcjAuGKYzB2/quOQ0YoKcIYMYMxBO
	JFrOb6R5l5UbyGBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EF23E1339F;
	Tue,  8 Dec 2026 13:15:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id QxKKMdoCGGudVAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 13:15:06 +0000
Date: Tue, 08 Dec 2026 14:15:06 +0100
Message-ID: <87se07oqw5.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz
Subject: Re: [PATCH] ALSA: hda: Validate codec address in get_response
In-Reply-To: <20261208131300.3777-1-sreekuttan2156239@gmail.com>
References: <20261205093729.3271-1-sreekuttan2156239@gmail.com>
	<20261208131300.3777-1-sreekuttan2156239@gmail.com>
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
X-Rspamd-Queue-Id: 318B31F889
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Spam-Score: -13.51

On Tue, 08 Dec 2026 14:13:00 +0100,
Sreeraj S Kurup wrote:
> 
> Hi Takashi,
> 
> My other patches were reviewed, but this patch has not been reviewed yet. 
> Could you please check if you received it?
> 
> Here is the lore.kernel.org link for reference: 
> https://lore.kernel.org/all/20261205093729.3271-1-sreekuttan2156239@gmail.com/

Applied now to for-next branch.  Thanks.


Takashi
