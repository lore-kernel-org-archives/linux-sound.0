Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297945;
	b=ovt5syleSyc1btntq2ULPNjplt5+dIwjGjt9WcvYFYe699hZyXt4lnK3rPDjtRU0JzAg
	 oKUuJw1OE4zgNDIPpIVx+H9jDrrIiWGBkLCIqh14d0j1fCY6pC+4g/NhH67fA2TTSRtRW
	 d90n1G32gEc19VHMEqOoT7wcOkkVQ+R8J4yiFaLsywgAVMYrrOffL9b++LApTehiRgzq3
	 d6e5Ei9smKqQ2Y1KRXxR8wTNMAqB0+e7J3YNaRM2KDTitR14Tp71OHC7YkYf+PCS/pn5v
	 SrZbPvhjs3+K3CAVMF0IVk/6UXseyYo4nLjya7SCHee1K2uBkFtZtUXyX60LTcauAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297945;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=AFpfNEvkmoo1SWuUeXA8+a4e6fCaNwpc/eexd7XdPmA=;
	b=MFVW/AGSI9A8mUr4gNMDJ83ItVjbCK+WFRDHAF8LzJz2/7YRvtuhmrV8j7ALNDDoDxMC
	 hb01GWsT4LjlvONmhDofz59wXffo2DSqfYrJcQ0YELl146bWSuILU26dt9TgrBw+WqDQY
	 koFW6hEDgLfM8PaNVndfric7eC3wMUemL/JNCyWtPEIcsSMlw4SmUTT7CmbM0VOjV3YIH
	 v116BINnJNadYwVYd5DwtgHaPKmnQorwYPu8qsEvVbOkZdD/aHYloedtXl8wPvX3IWtUk
	 iNe3k6EwtImivx5BZD3RMk/VUIRziam/YW7Il4Xi7cVMTR68OI7G5+G0v/b7nKFqXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rn4SxUPU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sYNxssJL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sXQZSqsl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A02Cf13L;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096FC606A32D;
	Thu,  3 Dec 2026 11:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rn4SxUPU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sYNxssJL;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sXQZSqsl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A02Cf13L
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1630B22C62;
	Thu,  3 Dec 2026 11:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297943; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AFpfNEvkmoo1SWuUeXA8+a4e6fCaNwpc/eexd7XdPmA=;
	b=rn4SxUPU1Aickg8GSEzjlSQZ73t2Z3BnNAK1qlc3WM8tHN08qF2SS9QnDB4ZmniFF2IaIn
	11K5rI/f8xzKy/YaxybPL6HYT30oFyg/rFtjTiWIiHmBwDHdjxhk/e+segoDICsqAiVBn7
	OHL39SjYvZBwlPNElfFmk7bbcoZ2YjQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297943;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AFpfNEvkmoo1SWuUeXA8+a4e6fCaNwpc/eexd7XdPmA=;
	b=sYNxssJLz8w1euE9EQUizIfSfn4SSnbF2AGI5Mwx/JL+u5PNMjvircCY7GFGg0UGbvLi+b
	P5AN/8to0FlQYvDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297942; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AFpfNEvkmoo1SWuUeXA8+a4e6fCaNwpc/eexd7XdPmA=;
	b=sXQZSqsl+uy8OooigRY2dOBRmXkiG2cEJrhucKwgrpokcKDmrSDkREJ08e1dV0Sj78bf3B
	RqPYr43M0XbPQXKvaLXsIbhppmoSzYZ6uzIrsjD1akniECiKFjTQvhChQzPTPPdSnrECsZ
	dbZ+SuUPzJ+xZBHKhB/Z+1iiINZTrZM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297942;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AFpfNEvkmoo1SWuUeXA8+a4e6fCaNwpc/eexd7XdPmA=;
	b=A02Cf13LdzTzSFEL/4Jzg9bjgOyNqKqE+XaRIodbXYFHFYss4tI0bf5/LvtCdnM+rGyS59
	yk3dnLf5heQA1oAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AA1321348F;
	Thu,  3 Dec 2026 11:39:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id d10uINVUEWuVaQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 11:39:01 +0000
Date: Thu, 03 Dec 2026 12:39:01 +0100
Message-ID: <87cxrivbje.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Prashant Aithal <prashant.aithal@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ivan Orlov <ivan.orlov0322@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH RESEND] Documentation: sound: fix "binded" typo in utimers.rst
In-Reply-To: <CA+tAuhM-jZ2ivUzcPVSQO9mGv0fH0LnnivT_cp_2r9odfgW_8g@mail.gmail.com>
References: <87cxrl1lsn.wl-tiwai@suse.de>
	<CA+tAuhM-jZ2ivUzcPVSQO9mGv0fH0LnnivT_cp_2r9odfgW_8g@mail.gmail.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,perex.cz,lwn.net,linuxfoundation.org,infradead.org,gmail.com,vger.kernel.org];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,infradead.org:email]
X-Spam-Score: -10.80

On Wed, 02 Dec 2026 21:18:15 +0100,
Prashant Aithal wrote:
> 
> The past tense of "bind" is "bound". Fix the typo in the
> userspace-driven timers documentation.
> 
> Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>
> Acked-by: Randy Dunlap <rdunlap@infradead.org>
> ---
> Resent because the previous submission had a line folded by the
> mailer and could not be applied. The patch itself is unchanged.
> 
>  Documentation/sound/utimers.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
> index ec21567d3..c9280e972 100644
> --- a/Documentation/sound/utimers.rst
> +++ b/Documentation/sound/utimers.rst
> @@ -79,7 +79,7 @@ So, the example code for creating and triggering the
> timer would be:

The same failure still seen here?


Takashi
