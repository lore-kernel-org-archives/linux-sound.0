Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077815;
	b=108ETR4xgs/7W2iTPkAbknxDbMk0jxULk0z6LWW21RBdp1RShRor7i1WS7uTr0SeT/Qw
	 mhpaNA4M4xpTR4r0PLrdkqkG43v8Jd0w6sDTnxAtPHWBIG5A0Of2SGC8tiMKL2RRk+8wf
	 hDIZnQS2VLiT/WtlcT1bkAmI1QnveslxvNPM4skB6MT78aMI5WqXmkfh4986Zq0i0Uu3+
	 5o/ojOTtAUQAdq6/7Ts/bifEwOH3XaWjpmrvxyGs61YjuZGVYBBki8P/YydKMU4y4L0/2
	 fCwGrxHSCXo5LKfY66q3lqN4stJT8bRZFL0kzisdDerVOXlqY6JPUc7JxrjZRwkABKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077815;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=9bwTyIQHMw0nsdJXCI+7cB85P320FV0tLsVN2d5iJ2U=;
	b=ub67z2POw6VO69G0WuyP6y+72GW7IsMba9aBN39QY+R7j6+dw+R7NoASR8wClEpsmG8p
	 cHDsi7ZZqk33VGeJSAH8B2jzS4mZRbvTAFiO1rrLVbFd3/zhiPlTH54YRiFhEN5Vo2dsk
	 fce5ifCrDDnFDvdzSUJSlIzrqWvG987Xn8/6EcYFs2UoxtrJQFDDRBhqmvsCcxJwu9wd/
	 UStY2RFQzjyleFQ4JRsfrOR0EFys/tjWD1SpZ5hQD+KmDwJ5RQJQYRlImt/xyR6dKuf2+
	 mpmT6KUu7aVN1WBZMAiOOuOMJOLjvD0umGXrGGDqcPJ0esUS884OXM/XTMvw3yQZ+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c1vdQhDz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7rPBMwbj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c1vdQhDz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7rPBMwbj;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98958606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 12:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98958606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c1vdQhDz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7rPBMwbj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c1vdQhDz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7rPBMwbj
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 681B41F750;
	Sat, 12 Dec 2026 12:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797077812; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9bwTyIQHMw0nsdJXCI+7cB85P320FV0tLsVN2d5iJ2U=;
	b=c1vdQhDzVBjdN+bD28URGenaWmSu1rYEIl7vSCxZRS7JgScqvMZhnnbIK7oen44DR34MdZ
	VsNoXJa7HqKqm6rzCmrMzQlgJWcAsq7Vd0+LJJD2Pzo9PFbfZhwyVt/zX1WqFtzk3zKSMo
	wMK5kCjaiMjJiK+n7Rba2jS0JQSA5DQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797077812;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9bwTyIQHMw0nsdJXCI+7cB85P320FV0tLsVN2d5iJ2U=;
	b=7rPBMwbj8YCxan7fn5HG9VKUEZTGEatATPJRK4rwNWHH///VeWe2Jr7+fOJHxC42l/yfmI
	9jiw7em46sBePXCA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=c1vdQhDz;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=7rPBMwbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797077812; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9bwTyIQHMw0nsdJXCI+7cB85P320FV0tLsVN2d5iJ2U=;
	b=c1vdQhDzVBjdN+bD28URGenaWmSu1rYEIl7vSCxZRS7JgScqvMZhnnbIK7oen44DR34MdZ
	VsNoXJa7HqKqm6rzCmrMzQlgJWcAsq7Vd0+LJJD2Pzo9PFbfZhwyVt/zX1WqFtzk3zKSMo
	wMK5kCjaiMjJiK+n7Rba2jS0JQSA5DQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797077812;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9bwTyIQHMw0nsdJXCI+7cB85P320FV0tLsVN2d5iJ2U=;
	b=7rPBMwbj8YCxan7fn5HG9VKUEZTGEatATPJRK4rwNWHH///VeWe2Jr7+fOJHxC42l/yfmI
	9jiw7em46sBePXCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E5264134B1;
	Sat, 12 Dec 2026 12:16:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id f4ZnLTM7HWslUwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 12:16:51 +0000
Date: Sat, 12 Dec 2026 13:16:51 +0100
Message-ID: <87o6aqwv64.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?ISO-8859-1?Q?=C9tienne?= Robert <etiennerobert33@gmail.com>
Cc: "Takashi Iwai" <tiwai@suse.de>,
	<perex@perex.cz>,
	<tiwai@suse.com>,
	<linux-sound@vger.kernel.org>,
	<mrwillporter@gmail.com>,
	<arc@gmx.li>
Subject: Re: [PATCH v2] ALSA: usb-audio: Add fixed input gain range for Audient iD14 MkII
In-Reply-To: <18f075eba4372f8a.cb893ad4395804cf.8525fa31046f8905@tower>
References: <20261211-id14-input-gain-v2-1-ff9cd7043a39@gmail.com>
	<87se02x4m9.wl-tiwai@suse.de>
	<18f075eba4372f8a.cb893ad4395804cf.8525fa31046f8905@tower>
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
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 681B41F750
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,gmx.li];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,perex.cz,suse.com,vger.kernel.org,gmail.com,gmx.li];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim]
X-Spam-Level: 
X-Spam-Score: -12.51

On Sat, 12 Dec 2026 09:58:26 +0100,
Étienne Robert wrote:
> 
> On Sat, 12 Dec 2026 09:52:46 +0100, Takashi Iwai wrote:
> > There is a large patch set for improving iD14 mixer support, and yours
> > might be addressed or integrated there, too?
> >   https://lore.kernel.org/20261206164605.3509988-1-mrwillporter@gmail.com
> 
> That series covers the iD14 MkI (2708:0002) only; the MkII stays on the
> generic driver. On the MkII the FU 11 gain control reads and writes
> fine and only its RANGE request stalls, so this patch just supplies the
> range in the generic path. It doesn't conflict with the series.

OK, even if so, the place to hook should be volume_control_quirk(), I
guess.  And there is an ongoing work to generalize this kind of mixer
volume quirk, too:
  https://lore.kernel.org/20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev


Takashi

> 
> Will, Christian: if you later move the MkII to mixer_audient, I can test
> on mine.
> 
> Thanks,
> Etienne
