Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.91.87.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083185;
	b=S32QFYW6S6JHh1gaktxGf8/BdxhgoO5lJHvkFjCNStqWss0Zi1qc97c6kIRQd5QiF3B1
	 I1+GUs8660dZUQD86Z2osEw17sHQe3qon90lSuC5gkCRfA/X5ZjTOMcUbEWPz1sbCWhqH
	 clVlZKIc8sg3qjrajmG9aeEG3Z7P9mQrbeTUuCz4zITxGhWFMMdNsB32jVhBexmK0I8ra
	 KLlvlFqx49qulCYaZn7ALJF/QbwTy8SNu96+vhO/bTgFPwQlIv21YGzc3jTXi+FPBp2+r
	 x4i76EMn5/9NxgV3oVMMP+a1aptnYKzMfmc40Og81FWfGmv4d/vxY5BnhOnIodAuzvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083185;
	h=DMARC-Filter:Received:Received:From:Organization:To:Subject:Date:
	 User-Agent:Cc:References:In-Reply-To:X-KMail-QuotePrefix:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Content-Disposition:Message-Id:
	 X-Pylter4U-dkim-type:DKIM-Signature:X-W4U-Auth;
	bh=1JVgdASWQZ6JLOcg768ZZ9gp5QfgnuzglfI29JHDM84=;
	b=Y9qfusRtAt/T4DduUswjoNcL/eZ2Hkfbo68bzMNsL/iVnE7MxZMH8WuSaHC2nEF725Kq
	 lvntNfjdKVrn1CbXbSozAHnDY8DpiQyH31ORkWlZI8V9X0LlJSPT+LORqFBqdLFShtVul
	 5nCarnQZLzRzbDU5VaGeB6KebHGteCTHYmqlbN/jBsfzSDIpu7qde2W1udhdabwFo4y0W
	 7OKg4iZf99BDyGrZaJh/EmZD30YiKDO6Ho2kk8JpZkKY4Gxi/ca+D9usRH+BtLeWgoIWX
	 WUFXlYzcp+hXzxcZ0A1YoezS3m8Qcy82yosFKHovUlF1vZZJL1CzCSS7X0laJKwPPtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pikron.com;
	spf=pass smtp.mailfrom=pikron.com;
	dkim=pass header.d=pikron.com header.i=@pikron.com header.a=rsa-sha256 header.s=w4u header.b=qLfb78EI;
	arc=none smtp.remote-ip=81.91.87.87
Received: from mx-8.mail.web4u.cz (smtp7.web4u.cz [81.91.87.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D05606A31A;
	Sat, 12 Dec 2026 13:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pikron.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pikron.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pikron.com header.i=@pikron.com header.a=rsa-sha256 header.s=w4u header.b=qLfb78EI
Received: from mx-8.mail.web4u.cz (localhost [IPv6:::1])
	by mx-8.mail.web4u.cz (Postfix) with ESMTP id 5A05320257A;
	Sat, 12 Dec 2026 14:46:17 +0100 (CET)
Received: from baree.pikron.com (unknown [84.242.78.234])
	(Authenticated sender: ppisa@pikron.com)
	by mx-8.mail.web4u.cz (Postfix) with ESMTPA id 13017201A93;
	Sat, 12 Dec 2026 14:46:17 +0100 (CET)
From: Pavel Pisa <ppisa@pikron.com>
Organization: PiKRON Ltd.
To: linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd934x: correct wcd934x_slim_set_hw_params mapping
Date: Sat, 12 Dec 2026 14:46:16 +0100
User-Agent: KMail/1.9.10
Cc: linux-arm-msm@vger.kernel.org,
 Srinivas Kandagatla <srini@kernel.org>,
 David Heidelberg <david@ixit.cz>,
 Mark Brown <broonie@kernel.org>,
 Shen Xiaopeng <doloers@hotmail.com>,
 Takashi Iwai <tiwai@suse.de>
References: <20261212123115.4811-1-ppisa@pikron.com>
In-Reply-To: <20261212123115.4811-1-ppisa@pikron.com>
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
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <202612121446.16290.ppisa@pikron.com>
X-Pylter4U-dkim-type: user
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pikron.com;
	i=@pikron.com; q=dns/txt; s=w4u; t=1797083177; h=from : date : to :
	subject; bh=ntcR8PtWHhq7otSiMl7P8/F0FfQkD4raWLmhbcq5m2U=;
	b=qLfb78EIu+E/aw42Pq7k8cNLxXc9LbyZQp8yJI8e2rtUBluR92PIhKq7xsYx5MQ9o2Ao8
	IEnryv4NtRkIs4tnyyfSgyW/69d0Iym0v0f39cFAfuh5mwlwMd+Q8jF6KTDORQv4L0wYsOM
	6sf877O1t0KEqc9sAsi72YOuflh1twl5wZxOqYbFy9flMIOfrYp0vj9KfjZD84Qdq7tCKzG
	+T+6hwAAlcmTZwPw2qRbz1FANkqSrQrieA+CkcMNAX04+MUODr1+5jzBfqCGrMKRkTD25ih
	V81XFkCkEMFD4w8GqA8pQ/Pjhjm8rzegKesEsGVx9vDknLWXmZuRwfjwiQfA==
X-W4U-Auth: cc616c9dfde4a3761fd029bc385cd73f2e5342d5

Heallo David and others,

the patch has been developed and tested on the sdm845-next
branch of

  https://codeberg.org/sdm845/linux.git

But then it has been reaplied and corrected for for-next
branch of

  git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git

where is not applied the patch

  ASoC: codecs: wcd934x: do not leak SLIM channel bits across ports

which is superseded by my changes. The bug to access unrelated/
out of bounds registers in the RX path=20

  WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port)

was there before the superseded patch and has not been
touched by it. The problem is that register access
macro expect RX port numbers to start from 0 but
the ch->port in the structure is shifted by 16
(WCD934X_RX_START) to use separate port numbers from
the TX path. The access of registers off by 0x40 is accessed
in the results.

As the real information about the registers structure
is kept secret behind Qualcomm's walls, I cannot
be sure that my reinterpretation of the registers
meaning from the sources is correct. But level
of code breakage found from the logical analysis
is frightening and I wonder that the mismatch did
not cause some more serious corruption.

As I have received sashiko-bot@kernel.org now
(attached below this e-mail), it seems that breakage
goes even deeper, because

WCD934X_SLIM_PGD_RX_PORT_CFG(p) definition is already
adjusted to be indexed by port number increased by
WCD934X_RX_START. So its seems that this Qualcomm
to hide things is really decorative and in contrast to
their proclamations during presentations Beyond Cyclictest:
Deploying PREEMPT_RT in Mixed-Criticality Industrial Systems
by Jitendra Sharma

  https://youtu.be/KHWCktMHtCg

I am usually working on the industrial and space critical
open-source project and the phones which I could use
(that is those I can trust and are based on mainline kernel)
are only my short glimpse is spare time, but it seems
that is is mess squared...

Is there somebody with access to the real datasheet to check

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/inc=
lude/linux/mfd/wcd934x/registers.h

how WCD934X_SLIM_PGD_RX_PORT_CFG(p) is indexed and how
are indexed.

I am quite sure, that WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0/1
cannot be indexed by 16+ value because it would overwrite
WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0 which are indexed from zero
for sure.

#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * p)
/* ports range from 10-16 */
#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(p)		(0x101 + 4 * p)
#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(p)		(0x140 + 4 * p)

As for the MULTI_CHNL registers, from the sashiko report,
it looks again that the bits should be set accumulated across
all ports but previous Google AI and other sources
indicated that multiple channels can be set per port
and bits corerspond to the active channels in the port.
But if sashiko analysis is right then there should
be one accumulator for all RX channels and another
for TX channels.

		regmap_read(wcd->if_regmap,
			    WCD934X_SLIM_PGD_PORT_INT_RX_SOURCE0 + j, &val);

I am adding google search AI results a after sashiko,
because it seems that the indexing is inconsistent
through the source file.=20

Missing return value setup in added return paths
is good sashiko catch. So I would add correction in the PATH V2 version

		ret =3D -EINVAL;
		goto err;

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


=2D---------  Forwarded Message  ----------

Subject: Re: [PATCH] ASoC: codecs: wcd934x: correct wcd934x_slim_set_hw_par=
ams mapping
Date: Saturday 12 of December 2026, 13:45:17
=46rom: sashiko-bot@kernel.org
To: "Pavel Pisa" <ppisa@pikron.com>, linux-sound@vger.kernel.org

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
=2D [High] ASoC: wcd934x: RX_PORT_CFG() writes to IRQ regs with 0-based
  port_num
=2D [High] ASoC: wcd934x: per-port masks break multi-channel SLIMbus port
  grouping
=2D [Medium] ASoC: wcd934x: uninitialized or stale ret on port validation
  error paths
=2D [Low] ASoC: wcd934x: missing Fixes trailer on bug-fix commit
=2D-

commit a08321df7a108318f7a46bbe9fd4fff4bd3978ac
Author: Pavel Pisa <ppisa@pikron.com>

> ASoC: codecs: wcd934x: correct wcd934x_slim_set_hw_params mapping
>
> The code ch->port directly for WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0
> indexing, but the logical RX port numbers are shifted
> by WCD934X_RX_START offset (16). The unrelated registers
> has been accessed by this mistake.
>
> The logic does not check and accumulate multichannel
> bit masks correctly when two channels are mapped
> to the single port.
>
> The register access macros would break if there
> an expression is used in the port number parameter.
>
> Signed-off-by: Pavel Pisa <ppisa@pikron.com>

[Severity: Low]
This fixes the WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0() register indexing in
wcd934x_slim_set_hw_params().  Should this include:

  Fixes: a61f3b4f476e ("ASoC: wcd934x: add support to wcd9340/wcd9341 codec=
")

[ ... ]

> diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
> index f274b24c58a75..194301e6f1ccc 100644
> --- a/sound/soc/codecs/wcd934x.c
> +++ b/sound/soc/codecs/wcd934x.c
> @@ -1692,7 +1692,8 @@ static int wcd934x_slim_set_hw_params(struct wcd934=
x_codec *wcd,
>  	struct list_head *slim_ch_list =3D &dai_data->slim_ch_list;
>  	struct slim_stream_config *cfg =3D &dai_data->sconfig;
>  	struct wcd934x_slim_ch *ch;
> -	u16 payload =3D 0;
> +	u8 rx_multi_mask[WCD934X_RX_MAX] =3D {0};
> +	u16 tx_multi_mask[WCD934X_TX_MAX] =3D {0};
>  	int ret, i;

[ ... ]

>  	list_for_each_entry(ch, slim_ch_list, list) {
> +		unsigned int port_num;
>  		cfg->chs[i++] =3D ch->ch_num;
>  		if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> +			if (ch->port < WCD934X_RX_START) {
> +				dev_err(wcd->dev, "%s: RX port %d < WCD934X_RX_START\n",
> +					__func__, ch->port);
> +				goto err;
> +			}
> +			port_num =3D ch->port - WCD934X_RX_START;
> +			if (port_num >=3D ARRAY_SIZE(rx_multi_mask)) {
> +				dev_err(wcd->dev, "%s: RX port %d exceeds WCD934X_RX_MAX\n",
> +					__func__, ch->port);
> +				goto err;
> +			}

[Severity: Medium]
Do these new port-range checks (and the matching TX checks below) jump to
err without setting ret?

ret is uninitialized before the loop, so failing on the first iteration
returns an uninitialized stack value and can trigger -Wmaybe-uninitialized.
=46ailing on a later iteration returns 0 from the prior regmap_write() after
freeing cfg->chs and skipping slim_stream_allocate(), leaving
dai_data->sruntime unset for wcd934x_trigger().  Assigning ret =3D -EINVAL
before each goto err would fix this.

> +			rx_multi_mask[port_num] |=3D BIT(ch->shift);
> +			dev_dbg(wcd->dev, "%s: RX port=3D%u ch=3D%u shift=3D%u mask=3D%u\n",
> +				__func__, ch->port, ch->ch_num, ch->shift, rx_multi_mask[port_num]);
> +
>  			/* write to interface device */
>  			ret =3D regmap_write(wcd->if_regmap,
> -			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port),
> -			   payload);
> +			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(port_num),
> +			   rx_multi_mask[port_num]);

[Severity: High]
Does replacing the stream-wide payload with per-port rx_multi_mask[] (and
tx_multi_mask[] below) break multi-channel SLIMbus port grouping?

Every entry in wcd->rx_chs[] and wcd->tx_chs[] has a distinct port and
shift (via WCD934X_SLIM_RX_CH() and WCD934X_SLIM_TX_CH()), so each port's
MULTI_CHNL register now gets only its own BIT(port_num) instead of the
combined mask of all ports in the stream.  This regresses multi-channel
capture and prevents the hardware from synchronizing peer ports in stereo
playback.

Also, even if two channels shared a port, writing MULTI_CHNL and PORT_CFG
inside the accumulation loop would enable the port with a partial mask on
the first channel.

[ ... ]

>  			/* configure the slave port for water mark and enable*/
>  			ret =3D regmap_write(wcd->if_regmap,
> -					WCD934X_SLIM_PGD_RX_PORT_CFG(ch->port),
> +					WCD934X_SLIM_PGD_RX_PORT_CFG(port_num),
>  					WCD934X_SLIM_WATER_MARK_VAL);

[Severity: High]
Does passing 0-based port_num to WCD934X_SLIM_PGD_RX_PORT_CFG() write
WCD934X_SLIM_WATER_MARK_VAL to the SLIMbus port interrupt registers instead
of the RX port configuration registers?

WCD934X_SLIM_PGD_RX_PORT_CFG(p) is defined as (0x30 + (p)) because it
previously took ch->port, which already includes the WCD934X_RX_START
(0x10) offset, while 0-based RX port config starts at
WCD934X_SLIM_PGD_PORT_CFG(p) (0x40 + (p)).

On every playback stream setup, passing port_num in 0..7 writes 0x05 to
0x30..0x37, clobbering the RX/TX port interrupt enable registers 0x30..0x33
concurrently used by wcd934x_slim_irq_handler() and
wcd934x_codec_enable_int_port(), while leaving the RX port watermark and
enable registers (0x40..0x47) unconfigured.  Either update
WCD934X_SLIM_PGD_RX_PORT_CFG(p) to use base 0x40 or use
WCD934X_SLIM_PGD_PORT_CFG(port_num).

=2D-=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212123115.4811=
=2D1-ppisa@pikron.com?part=3D1

=2D------------------------------------------------------

Google AI report

3. How These Macros Map to Qualcomm WCD934x SLIMbus PGD Hardware Registers
The Qualcomm WCD9335 and WCD934x codecs share a common SLIMbus PGD interfac=
e block layout (SLIM_DEV_IDX_WCD9340 =3D 0x1):
Macro in registers.h	Formula	Hardware Register & Address Space Mapping
WCD934X_SLIM_PGD_RX_PORT_CFG(p)	0x30 + p	Legacy / Collision (0x30=E2=80=930=
x3F): Overlaps with the Port Interrupt Enable (INT_EN0 at 0x30), Status=20
(0x34=E2=80=930x37), and Clear (0x38=E2=80=930x3B) registers rather than de=
dicated RX port configuration.
WCD934X_SLIM_PGD_PORT_CFG(p)	0x40 + p	SLIM_PGD_PORT_CFGn (0x40=E2=80=930x4F=
): Unified per-port configuration bank covering the initial 16 hardware=20
ports (p =3D 0..15).
WCD934X_SLIM_PGD_TX_PORT_CFG(p)	0x50 + p	Upper Port Config (0x50=E2=80=930x=
5F): Continues the linear port configuration array for higher port indices =
(p=20
=3D 16..31), which Linux drivers frequently apply to RX ports (0x50 + (port=
_id - 16)).
WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)	0x100 + 4 * p	TX Multi-Channel Bit=
mask (0x100+): Uses a 4-byte stride per port (0x100 to 0x13F for TX=20
ports 0=E2=80=9315) to map up to 32 SLIMbus channels across multi-byte regi=
sters.
Key Hardware Alignment Details

    Interrupt Register Collision (0x30 + p): Because offsets 0x30=E2=80=930=
x3B are assigned to PGD port interrupt control flags (INT_EN0, INT_STATUS, =
INT_CLR),=20
writing RX port configurations via 0x30 + p corrupts interrupt status and e=
nable bits.
    Continuous Port Indexing (0x40 vs. 0x50): Qualcomm hardware lays out po=
rt configurations contiguously across base 0x40. Indices 0=E2=80=9315 fall =
into=20
0x40=E2=80=930x4F (PORT_CFG), while upper ports 16=E2=80=9331 spill into 0x=
50=E2=80=930x5F, which is labeled as TX_PORT_CFG in the header.
    Multi-Channel Register Strides (0x100 vs. 0x140): TX port multi-channel=
 registers span 0x100 + 4 * p (0x100=E2=80=930x13F), whereas RX port multi-=
channel=20
registers span 0x140 + 4 * p (0x140=E2=80=930x17F), with each 4-byte block =
handling 32 channel bits.

Please paste the text of the Sashiko report (or the patch diff from ppisa@p=
ikron.com) so I can verify its exact claims against=20
sound/soc/codecs/wcd934x.c and registers.h.
