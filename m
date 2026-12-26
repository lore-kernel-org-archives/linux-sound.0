Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283501;
	b=mSSgigp5hjjFboqPUiBTI7331oJ+ZVSWTjV7gEvWWtcJ7y5tq4FrtaMlAOwco9Ln92Og
	 f/AzUeaSvtBNcXvabPC5gf7ZGUIVnwz8sXHGSg/IhfzlOPrpgtNY519QOIYmtsGumrY2+
	 OMIH53BnPGfWopLWMoBt2aRA7iQYGcsx/qqGHzIHANjwMd0jDczRupnK4kX3o+PMUW06r
	 mEsMOv6jEuUtNQsi8FSJ1ikwoDRfgyj1jf4HfkR1N4FhBr/xa5J95tjwmNiYo8U4XUxqY
	 f3CMSMv1ER0aCssoDC6ysgc9/qYw12U0+ZG70F+EfxqM4ffTypc1VgusjYIV0IZu8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283501;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=l4Rbh5k2TD9xiEN//T/N1CWQJbHCx5jGE3wlCZiclp4=;
	b=mhRaZK53YrFU7q/CWzUM7VVGg6xNxNuYkGyEt6QI628CvKzggl16b8XIYkrFxCDWFxg8
	 e17+x+zLbT50Z2nJaVbtzYKhsEh1arkmWP/B12AkbhNZOk811V7l/kkZN7YKrKwFOouk6
	 sXReFuaVG5eQD4+cMwcov/hDpafg5TWgGYYwcaymGxRb3KQCshaImSAwSiOtqkoaBiS72
	 RqPSrjE/Q/OaQlBM33+0ICFmaSwejzQ4J77N8HKxZhHcemA5ySjlxlRv79VV840SNllpM
	 CfL9XvhEo17fYaR2/LjIq7ePvTIPIYvtbOnfPxkH/DzdzhxBJi/lH/8O/pY6LLkLHPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=AkgS3pHS;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1084F606A324
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1084F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=AkgS3pHS
DKIM2-Signature:  i=1; m=1; t=1798283499;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:lOO7IQjBfwWdEsESxt7ww9OE7VhF
   ghrMnpK1+2HR4164wHm0tgVfSzYGTbHj045AvCAbHm+L9vzRWS3CzqPGZXKO07w+Gs/c2ds9QhH
   2kRrTFBLWw5FnpnEJ1fFLQYSHH3CQt2iICebsKXkzl5zurM36SAEQyM8fLhJElvPhadqGFBUJDI
   yoI/VszDmpJ/SsFht/DqowVljHqanmXfupJBsauJi0+UurZAoor6sr1rWK5/QpzvCjB6CEVnsGP
   YR6fpk6ifns9asriZ9az/lQxl9ETnzB+GdpzaQxVq3CvxQStZ+zXrmLpGIwd4oskUuRvT8v7y5v
   g1HpIs/DY4CxUA==;
Message-Instance:  m=1;
 h=sha256:
   D7Svtg45V06+gDbhq2SMBEPbMgiWgHup1085mm6tJEQ=:
   1aYLZSrp5nJZ+0EPGhgmUF5AdCPjc2A23a16j6GtNBY=,
  sha512:
   2K3XQHlsq7gVXQtm0amJdKuWBDgTPJXXMnUndwOLnjFkVkheblH3nFfUzWS72j2Ff5asPjXYuCw/EmhQzTVW+g==:
   6auFyw0qVLYNE0VuCPE8FdaEg+5TMSnHigjXADh+NTvlk55eeHZQBc5P/6iEG1XmH8ob9LLYvKIcKYXPas+vrA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1798283491; x=1798888291; i=arc@gmx.li;
	bh=l4Rbh5k2TD9xiEN//T/N1CWQJbHCx5jGE3wlCZiclp4=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=AkgS3pHSiWy+bSgqsshJBE91+wqHrsKHcWchwl2jbSuGpQfDiYiggfRZUiHZoZ+a
	 rtjWQ7+D5mDXKlPEU8mE5b1+EHg/G6mOXkcif1jsBXXPabB2iUHjoQoQJPm6gFrux
	 1rgMtib89QrP4sJBbVMVZJZA4D+fTNrjMnuhUy9asV90mwLnOdHyVaVMWnTzu6BdB
	 qD32ArctfcBCnbmLDsTtWshX7oujyWAi8qLo3lyei5A2kEzMK4rA4emqK3iyguPCS
	 1NaAdKxnsFTuEXXRciXcB0kJdvO7uH3LMQs52ijd/VI9j/apKBoQW+x57Pw94Ic/h
	 BTKdj29Ejm8aHJXLwQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MIx3I-1xwLEm3ohm-00I2Ut; Sat, 26
 Dec 2026 12:11:31 +0100
Date: Sat, 26 Dec 2026 12:11:30 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on
 resume
Message-ID: <ay-g2TA_7WSZJZRp@khmer.arcnet>
References: <aybHcOFFcah1jaot@khmer.arcnet>
 <20261221030248.45154-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261221030248.45154-1-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:/wWsko0n8quulGuaShOx1BpJ5ESfexqMMkDXV8TBqPLOTYtThcU
 Xy5KOKUqzq7aHREhET6zBQ/fRmjUH3+EnN9NYjinbq3qJQiwXC300PUmJMzCHJ0WmgrR+hO
 YhEL6s3suvWUN3SgvhfdsEGCkIa38egHq1oCv8HHtcXiHthUG1gJiAaeFCzxVwOR4hVxJCo
 iw5Xw3oThaDvZYPvQqAWg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:EI4/oW1ML4U=;NJ9PcXysfIaaSmg3j+UGXHrRvPF
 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

Hi Will,

On Sun, Dec 20, 2026 at 09:02:48PM -0600, Will Porter wrote:
> Thanks for testing.
>=20
> Since the restore runs on every runtime resume, it sounds like the EVO4
> crosspoints can hit this race in normal use even if the device keeps
> its state across suspend.

OK, so that means my testing probably didn't bring much news as I could
neither produce a situation where the value set by the resume callback
would actually make a difference nor show any difference patch 23 would
make :(

> I agree that fixing resume locking should make the ordering patch
> unnecessary.
> [...]
> How about keeping the ordering fix as a separate patch 23 in v6? That
> lets one revert remove it once the resume-locking RFC lands. Or would
> you still rather initialize the crosspoints to safe defaults instead?

My thinking is that we plan to submit two patches to fix separate issues
to a broader audience (both issues touch the generic driver and several
specific ones). I'm not sure how these discussions will go and if one will
be accepted much faster than the other.

If we now introduce an interdependency between both patches solely in our
own driver (the fixes are independent in other drivers because they expose
both bugs) we potentially complicate the process of fixing them because we
can't apply the second one without the first if fixing the first turns out
to be more complicated or if the discussion simply takes longer - and we
might even end up mixing both discussions which will complicate things
further.

That said, it's probably preferable to fix both issues more or less at
the same time anyway because unless if we manage to find a more beautiful
interrupt patch, it will increase the resume race window for everyone so
if there's no way to keep the fixes independent I'm OK with keeping patch
23 separate (any patch fixing this should be separate anyway as we might
want to revert it to remove dead code after the fix).

> Also, I will update the v6 cover letter's Tests section with the EVO4
> results you mentioned.

OK, thanks.
  Christian
