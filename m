Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656814;
	b=bFeVpeA2Fw/UIntRMQvTiDpbex4j6zpoN0MLGvNBf0pp7klfWzIZaFtO+D/JqQOnswDa
	 4xLjnIvEdT4CKJX2liIoDWuNWo1/5QDygbfaIkDUDxdwyejHWAPalG/GAS2EQwZBiTqde
	 SyFylCq+RsNAeFsckzGOiZb7978wqBNOACBhw1InRUpw+U8PavedeEJMsO5i+mlS3i84J
	 AfheJ+SrVv7wrWuQglfSaHiP5ut60OGCGNIbzDErrmZLWQYzWRWeuuN/1FofxoyvCk0Sc
	 F5FcLuhOrLlKvDK6TfTRRI3jxt1z1CNT6JnTKGfuzzcqP2W9PlOZztiGUC/PRzCTqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656814;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=9rjgd8oIV4ZrlSzQ13hDvgBykpkgNNsqcb0IP4TOYc8=;
	b=1KyWCdr1lJM/DRtRcDxe75XBFXEtnXlrnHfPRQWfypW/svosKQHrPeVMnh4lqau+Ttni
	 Ykc4GyuWWPUvjAYIz4lOK18dTIgSTAB+msbYmadNQQx2Vz/YMnzhc+tAQbjBpAU7zIHbS
	 oavsBz+NYeW8d/pPs5CY5e/MGaHZprbhYFiNcvOX8TwPn9wnfBDdySPnZZA9Ppy1JNsYX
	 a/k/q04AZA5sUc9TR6tsrR3+3Rh608S83D8UXuUJl3sr8E5sRkWohNNOUyENOGMbMiYO3
	 zzuwAXghFYj39NF3J7JD7g9dRbPkGH9shMqL+HXrhQaKnCqrLlTnY3Kid71pfA2OqhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iFV+uv+6;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KbRHqo+h;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YtWG8Qh4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0aR2LpXZ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3877606A695
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3877606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iFV+uv+6;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KbRHqo+h;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YtWG8Qh4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0aR2LpXZ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EE5C7375D8;
	Mon,  7 Dec 2026 15:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796656812; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9rjgd8oIV4ZrlSzQ13hDvgBykpkgNNsqcb0IP4TOYc8=;
	b=iFV+uv+6q68lpa+G8mQt3jo3kP7oVlaccOXPzdwvA+of3ShnmJ1zFL7nC52rUvsL9FcRd+
	JP4guXtSpavMrEnvesKv9RrqwuhqfPbdDeKmA8bYtbmc8/hGySyvYdOjugHphxZRubq32/
	DRESE0+eFlUtv53EufNKhJP5ifHUqd4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796656812;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9rjgd8oIV4ZrlSzQ13hDvgBykpkgNNsqcb0IP4TOYc8=;
	b=KbRHqo+h8H2Eo92mbYCwxrLUsOG1mc1m09DV3a/xX2qzjrTOARxseRgi9QjSuqL9aqBupL
	ZbGIE8/lPB6v7OBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=YtWG8Qh4;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=0aR2LpXZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796656811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9rjgd8oIV4ZrlSzQ13hDvgBykpkgNNsqcb0IP4TOYc8=;
	b=YtWG8Qh4sKINzpogtItiZ/Vz18sdHFNJ8NWJzsz3LRe3W/RweCf+Bzwxi6+hYNFXh8KIZ9
	65CTuxv7iRRgKX75jxhwBVINnaBGbjOPHSsPzkh1TKGPSR4BD8DxiY7A8xi4XOgSdXcEyg
	0F0+DEVljhSopWq9Igq0jVXmoYr5Bl0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796656811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9rjgd8oIV4ZrlSzQ13hDvgBykpkgNNsqcb0IP4TOYc8=;
	b=0aR2LpXZDNu+gCtm9WTWGLK+0/gDr1V2Wvw9UiNUE9yjeeX7iVp0PaJV7ENI5ifqoW7Fng
	oPYExblYM1EFzcCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AAFA5137AC;
	Mon,  7 Dec 2026 15:20:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7mI1IqvOFmtfHgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:20:11 +0000
Date: Mon, 07 Dec 2026 16:20:11 +0100
Message-ID: <878q21qfro.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?ISO-8859-1?Q?Pr=E9nom=3F?= Ahmed <ahmedabdelmoumen05@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org
Subject: Re: [REQUEST] Add Reported-by tag to d9e82ee7fd51 - correction
In-Reply-To: <CAN+TWHTaUExs4iWMUYzUhTxA_MSQMpmcuZZqpR_DGHDBpZEUag@mail.gmail.com>
References: <CAN+TWHTaUExs4iWMUYzUhTxA_MSQMpmcuZZqpR_DGHDBpZEUag@mail.gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: EE5C7375D8
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim]
X-Spam-Score: -12.51

On Mon, 07 Dec 2026 16:09:55 +0100,
Prénom? Ahmed wrote:
> 
> Hi Takashi,
> 
> Sorry for the quick follow-up. I made an error in my previous email —
> the correct email address for the Reported-by tag should be:
> 
>   Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
> 
> Please use this one instead. Apologies for the confusion.

It's been already in Linus tree, so no way to correct, unfortunately.


Takashi
