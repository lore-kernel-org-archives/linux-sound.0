Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926650;
	b=nLVKLoE65Pk+bnYPvKhop4VDaOC67ymvAK6oLzTXt9PPDCiHk32x93uxNUpcTfS5/NVO
	 4j50E3gIzpcsdYLbXpWJYMoByQ9Izd2mBOmXinjcNx53d/Hvntgx33WkdlRUwzm2kAZBX
	 iqq48XABie1LjuXG5uDVdtnfSjuSDipLSLG9IdmQ/xarmAkrX257ThQZH6OZwv5ixE69U
	 shsOmIeFGtgAh36x7Jm7L54FCCDusX0Et7wK4CfDo2v8rteqilfa3/AAlVNoqIDm8iAQ/
	 Jzba9LuyDxIqrskPpKD0cLZuKFaZeODregFPeS+4C6Wlk/axn6lUxmgiqUs7/8JqRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926650;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=Js/VvFvSkbcOk9hb/xuRQXTCtCiQ0FoyTKWDiaeg0+Y=;
	b=TbwtvkbIiMJMwaZIZT+2AFiUoygjXtlseVklWpwgnNqcahthmhZi1TKHS9H2EOYiUGEx
	 gG+vnDimaedn4AbD4dfvUJwsNg4RPrtvj9cZmeP9VPiYFEIZQC8i1YvaSF7uyrb1GnewJ
	 a07D5mkE+NDTRIX2E8bcHC1YI2hpr6zL2vvgIpvNZ2GqNGNKptgcpI99w1GqikOuovZWh
	 x7SlPCcBDxC+VOSHffKYwB3EhuHx/cNG0J9K9R5mywBZB6c58NY1kfqQQQqcGc7lovg7Q
	 lZW9eovaw27NiAp2vDAE148hlqaKS5uJbZPux5Q6AA4PStokkkcoqYzidAUPNWM2SRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="FzGWkkv/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qdNyu5DC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="FzGWkkv/";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qdNyu5DC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E9C606A336;
	Thu, 10 Dec 2026 18:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E9C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FzGWkkv/;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qdNyu5DC;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FzGWkkv/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qdNyu5DC
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C587733BB3;
	Thu, 10 Dec 2026 18:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796926645; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Js/VvFvSkbcOk9hb/xuRQXTCtCiQ0FoyTKWDiaeg0+Y=;
	b=FzGWkkv/j7WsMmJX0GwIXYDaQvAiObednsSIAXic4b4arwhQlNRAutPQgI61pIatUYmb88
	yG3YXD5sOTip5NDlADVbMwURPzCHGhzTD6K82v2zgv7NjoPn6k0/gKnE3/3T4lTvl5pDG5
	zZsjqHHQZGDz+HT1su59TQSCvn+ln+Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796926645;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Js/VvFvSkbcOk9hb/xuRQXTCtCiQ0FoyTKWDiaeg0+Y=;
	b=qdNyu5DCk5hvAjt+NkSXQNsc/21CbBgivrYbEcV/VCIy1WM7wD6vYSSEZWqUHl8EQ+o567
	o0hqm9K3ZggN5qDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="FzGWkkv/";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=qdNyu5DC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796926645; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Js/VvFvSkbcOk9hb/xuRQXTCtCiQ0FoyTKWDiaeg0+Y=;
	b=FzGWkkv/j7WsMmJX0GwIXYDaQvAiObednsSIAXic4b4arwhQlNRAutPQgI61pIatUYmb88
	yG3YXD5sOTip5NDlADVbMwURPzCHGhzTD6K82v2zgv7NjoPn6k0/gKnE3/3T4lTvl5pDG5
	zZsjqHHQZGDz+HT1su59TQSCvn+ln+Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796926645;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Js/VvFvSkbcOk9hb/xuRQXTCtCiQ0FoyTKWDiaeg0+Y=;
	b=qdNyu5DCk5hvAjt+NkSXQNsc/21CbBgivrYbEcV/VCIy1WM7wD6vYSSEZWqUHl8EQ+o567
	o0hqm9K3ZggN5qDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7DFB513504;
	Thu, 10 Dec 2026 18:17:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AKJmFbXsGmtHUwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 18:17:25 +0000
Date: Thu, 10 Dec 2026 19:17:25 +0100
Message-ID: <87wlph6lvu.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Derin Eryilmaz <derineryilmaz0@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X 16-bg0xxx
In-Reply-To: <20261210174324.153032-1-derineryilmaz0@gmail.com>
References: <20261210174324.153032-1-derineryilmaz0@gmail.com>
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
X-Rspamd-Queue-Id: C587733BB3
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.51

On Thu, 10 Dec 2026 18:43:24 +0100,
Derin Eryilmaz wrote:
> 
> The HP OmniBook X Laptop 16-bg0xxx has an ALC245 codec and reports PCI
> SSID 103c:8e60. That SSID is already listed for the HP OmniBook 7
> Laptop 16-bh0xxx. The current entry sets up the speaker mute LED
> through COEF 0x0b, but it does not configure the microphone mute LED.
> There is no micmute entry in /sys/class/leds and the LED never lights.
> 
> This fix makes the microphone LED work properly, confirmed on my device.
> The same SSID is shared with the 16-bh0xxx, which I do not have.
> 
> Signed-off-by: Derin Eryilmaz <derineryilmaz0@gmail.com>

Applied now.  Thanks.


Takashi
