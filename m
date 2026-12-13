Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=147.32.210.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159313;
	b=274e3KSo58OyQkoBw2SklVlGHrY6qNLYFWg/nVZfn6d4I84092jofbfkW4LNou4XzVNV
	 Zv3RpSaAHXvMi/G+JRAlx66CmChHFyP84Yb32Q+qPTPybMzZpKzDbuGZhn12Hldo6ZEtG
	 y+YkgG2BH41VkA1AyeNwLFlihW4NU4BPgrrt89m1vMPuWeGBS1tA6A857LhXzjF8Mwros
	 lipikLLPZgiNlJuIhmvjxgfNLXLXZpCw/OMsXboIu8U7m6zvzIVY9BFLlC/pPxkc2kk0s
	 /DtY1t8Q2qmO/ed/w4XUGeluxAaTWcz5BV/Mn6PYAyuNDYmzi2DSoRUwoHi0oK8R7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159313;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:From:
	 Organization:To:Subject:Date:User-Agent:Cc:References:In-Reply-To:
	 X-KMail-QuotePrefix:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:Message-Id;
	bh=YibJmVSvlPRglAQzNRuohtWrC3C1LAgQ0+GLhA/IrtE=;
	b=G34cDPkBzKD+X+a9StUb7Yff2c7RIPJ2YZDFcI5elnFesOa80Fpn4xc65YW/722nrNnr
	 6D7/bfZuQBQdSvWGI7sdH4GeF4SAdfftkX1YswLT58XnBNWJLT0JbYC63whDgZWH58aMi
	 jJZhMi6/8KUVFhk4T5fEFZBIBnk+EFSy8xJpdEFHw2YVEqFqjxeFvYMyrNw6pgxs73qu1
	 fpYL/W604hkseg98V25t+KFVgB7ouIsRWtW+Dk7uHYV/lvJ//OeHLQe20bq/zcEhpd2CK
	 Bi9CW8m0AXVPOYclHqm8i+D5QGgRYcKkmhAalSqK5NVcekRINg6Qn7k9qlb0buPJIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pikron.com;
	spf=pass smtp.mailfrom=fel.cvut.cz;
	arc=none smtp.remote-ip=147.32.210.153
Received: from smtpx.fel.cvut.cz (smtpx.feld.cvut.cz [147.32.210.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0A0606A31D;
	Sun, 13 Dec 2026 10:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pikron.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fel.cvut.cz
Received: from localhost (unknown [192.168.200.27])
	by smtpx.fel.cvut.cz (Postfix) with ESMTP id 2B3C73AEC4;
	Sun, 13 Dec 2026 11:55:02 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id fX2O104iDOc8; Sun, 13 Dec 2026 11:55:00 +0100 (CET)
Received: from baree.pikron.com (static-84-242-78-234.bb.vodafone.cz [84.242.78.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pisa)
	by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 80D0B3ADE5;
	Sun, 13 Dec 2026 11:53:59 +0100 (CET)
From: Pavel Pisa <ppisa@pikron.com>
Organization: PiKRON Ltd.
To: Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v2] ASoC: codecs: wcd934x: correct wcd934x_slim_set_hw_params mapping
Date: Sun, 13 Dec 2026 11:53:58 +0100
User-Agent: KMail/1.9.10
Cc: linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 Srinivas Kandagatla <srini@kernel.org>,
 David Heidelberg <david@ixit.cz>,
 Shen Xiaopeng <doloers@hotmail.com>,
 Takashi Iwai <tiwai@suse.de>,
 Lee Jones <lee@kernel.org>
References: <20261212163340.9419-1-ppisa@pikron.com> <3c4c2077-bcaa-4185-b7dd-9097de1ba2ad@sirena.org.uk>
In-Reply-To: <3c4c2077-bcaa-4185-b7dd-9097de1ba2ad@sirena.org.uk>
X-KMail-QuotePrefix: > 
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202612131153.59022.ppisa@pikron.com>

Hello Mark,

thanks for reply

On Sunday 13 of December 2026 00:35:45 Mark Brown wrote:
> On Sat, Dec 12, 2026 at 05:33:40PM +0100, Pavel Pisa wrote:
> > The code ch->port directly for WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0
> > indexing, but the logical RX port numbers are shifted
> > by WCD934X_RX_START offset (16). The unrelated registers
> > has been accessed by this mistake.
>
> This doesn't apply against current code, please check and resend.

Please specify, which repository and branch is preferred base.
My usual areas of work are quite different than the sound
subsystem. I have guessed next repository

git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git

and branch "for-next" as good base for 7.5 material preparation
and discussion. The patch applied well to yesterday
efcfa2959d6236d42e12f37349d456c92d97c15e as well as to the
current c9ee4955c4994bb90df561d9d3530574dc8b19e8

If you prefer, I split the patch to the four steps.
The first would be to correct random registers access
and to keep include/linux/mfd/wcd934x/registers.h
unchanged I can use WCD934X_SLIM_PGD_PORT_CFG
as the base instead of WCD934X_SLIM_PGD_RX_PORT_CFG
to keep source sane.

Then the change to include/linux/mfd/wcd934x/registers.h
can be sent. When accepted then the followup update
to adapt to this change with
use of WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_1

The last is reorganization of the multichannel bits
setting where I would be really happy to obtain
information if the channel synchronization bits should
be set the same in all ports to somehow match together
or if only bits matching given port related channel(s)
should be set.

This could be better to review but can be more complication
to apply to downstream projects because of different speed
of propagation of related parts to the header file
and code.

I think that same mess and access of unrelated registers
happens in sound/soc/codecs/wcd9335.c which is similar
to wcd934x.c and there is the same question about
intended use of the synchronization bits

ret = regmap_write(wcd->if_regmap,
                   WCD9335_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port),
                   payload)

Best wishes,

                Pavel

                Pavel Pisa

    phone:      +420 603531357
    e-mail:     pisa@cmp.felk.cvut.cz
    Department of Control Engineering FEE CVUT
    Karlovo namesti 13, 121 35, Prague 2
    university: http://control.fel.cvut.cz/
    personal:   http://cmp.felk.cvut.cz/~pisa
    company:    https://pikron.com/ PiKRON s.r.o.
    Kankovskeho 1235, 182 00 Praha 8, Czech Republic
    projects:   https://www.openhub.net/accounts/ppisa
    social:     https://social.kernel.org/ppisa
    CAN related:http://canbus.pages.fel.cvut.cz/
    RISC-V education: https://comparch.edu.cvut.cz/
    Open Technologies Research Education and Exchange Services
    https://gitlab.fel.cvut.cz/otrees/org/-/wikis/home
