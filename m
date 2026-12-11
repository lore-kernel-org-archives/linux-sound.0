Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008792;
	b=loFOeo5q0qTdbmTD2UuViVxRfAZwlFlmfNi2y2TYC6xziKfZYO/kQ/nVece7khz9hzMr
	 jWrzDnGNzYfXl1yYk0UBfdqf/QM2gKvEeFeVG7ZbrXfBD400IRBZqUJxU8YWXiRUGxs8V
	 izsSeFfHPr5TO3qAlegmXvB7CYmzi6YfRrwMcJr8Ep3oM8Vpx1xE4OrHFJlrTGRGCIGjP
	 9DFH0hmrltDRxnQaAjlM3AqPf7wZwnJhlQItSBtrlkmjJYPHOKUBUlQ6DzfRMnEY2jmig
	 trmySchKlCIF13r/otE6i0Dj2CTAts53oN9yQT5iNdUqt3z9kQX0Eai425FE60LCsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008792;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=pVJEys9TrW5qH7i4iConotypHN+mH5k5a40Aenf9ZiXi30zNkzNrXcDzyWYgw2Fld0+m
	 C2jFMfXAsz4u5dS9SOkWJz4hcFpwOGufbI+AUhcqSLV1lzlgqMYOjQqDaKfRSDsgsohgV
	 6GHRqsULuHLeP4kuOOLDue6IRJhhkWxuQoRv6LGF9xDWYde0GL6Qd7w6uxCjJE4wncCnK
	 iLz0kVXN3pFJ8IQi1i0LztDFQ/4/38Rx+WZsWsV7DF4ZQtM7Jj5CbFCb3RmfdXeAr/0Ep
	 phiFvihoJe7MEUEHNKzQuXCMFqHubyHph+Cg/pEZxlbHMf2dk1Y+TtRljR/DvwU+alg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pAXJk3l5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DQTxJmFI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A1ozxTts;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="BXpDBi0/";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4298D606A33C;
	Fri, 11 Dec 2026 17:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4298D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pAXJk3l5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DQTxJmFI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A1ozxTts;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BXpDBi0/
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 20BB71F836;
	Fri, 11 Dec 2026 17:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797008790; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=pAXJk3l5sv6LOvBzTgfzeszty8IYjKTmbG67xemBfIJUP2g5x1XMLrFf9WTG2fj+eCnLRD
	dXIiEsAPWjNMMLhDjMK0/YhoHLzgCZeRkEE48rOkzzT1JnBXUQcM3gnzwTK5z7hKLeau4O
	D54aSyZqH87s7rzCFs/SJKDTo83iArU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797008790;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=DQTxJmFIua+lEx2oduOJSIcXD8boxyPaKpStQhBWRV58Trqb2AoTUlx3OwJn/MaNevnjIY
	dbogdaL6eDZbPDBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797008789; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=A1ozxTtsACa4DAaipxNffNkMgQ0QHgEAh0FRI1LEcfH0isUhpkvYb/06TLOTipNam8dGbx
	219AeviPig35/5ax8idrFBLX1CyZ144eCUu84+CRDHHLX/UMIiaSN1wIAQifutH2Em0JpH
	HUVvLSmIVjfRb95xP+u3r6BmFAZKvpo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797008789;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dzzdsgspS0VR/Gfvgm0FL0r76r1OLeKrh7z/qbSPr6Y=;
	b=BXpDBi0/QOnCz+eXj78+JG5wwdwOwjRRWRngzy2Ne2XXI/RnOxqbh6m/yu+ZUVYdThrJhF
	VQ6IRH9cWMGGOaAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A5A3413316;
	Fri, 11 Dec 2026 17:06:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GzE3H5QtHGuCXwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 17:06:28 +0000
Date: Fri, 11 Dec 2026 18:06:28 +0100
Message-ID: <87bj6rycff.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: atmel: ac97c: request IRQ after chip state initialization
In-Reply-To: <20261211085442.462684-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211085442.462684-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,pku.edu.cn:email]
X-Spam-Level: 

On Fri, 11 Dec 2026 09:54:41 +0100,
Yuanfu Xie wrote:
> 
> atmel_ac97c_probe() calls devm_request_irq() before chip->pdev,
> chip->card and chip->regs are assigned. devm_request_irq() enables the
> interrupt line immediately, and atmel_ac97c_interrupt() starts with
> ac97c_readl(chip, SR), so an interrupt delivered in that window
> dereferences a NULL chip->regs and oopses in hardirq context.
> 
> The peripheral clock is enabled before the request, interrupts are not
> masked before it, and the controller reset is only issued after it, so a
> pending interrupt left by the firmware or by a previous user of the
> controller reaches the handler right away.
> 
> Initialize the fields used by the interrupt handler and reset the
> controller before publishing the handler.
> 
> Fixes: df163587eab1 ("ALSA: snd-atmel-ac97c: enable interrupts to catch events for error reporting")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
