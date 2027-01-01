Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819255;
	b=SfzKmNCDdA51P4akapu4DdX5ODRx87VDHrVq6yfP+TQlRobknncIk2pqwiTcLwNzdjXr
	 +e5/nP0TiXoGa0/9/FcS16v7LWtxh7+5Et+VSJMrd4ghVy1fR4yPoUR0lP4nRSGHW9gFY
	 uM0pNWerIKNvAu6k1uKby01r64wz9bnpcH1f4vxub1QXA7w8svgkQtXKMxKfWHNV8HZBJ
	 Qa7l8NYNCdMQvfutvXJquoVKyzFk/01Uyhpw0EDRFfb5iGG339EIm6TfKo8+ZZ/Cboix0
	 pwLcLir5SdQh4SioG1sYk+hIRKPQdCWkejW4rgyelJd7J0QeWUv9T6/L0TXvEl+M5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mfm6BLdcFpbhuNVh+pDe3DECagvrLEZXbLgNZMfpVSU=;
	b=wWVIAy4mr51dTXhVczvZD5503bGbNGF8rIAGnwtlBnCxXJaT0hiXpHBIWYHv0DtdqlyL
	 oZ7ZARsF6vbfMuCeGduZHKU4UDcP6yval5p2L4t9S/aFe6+ve45EOm2P38WIfThRuG4WJ
	 QyIXuXgp42mYfw5/Yg1IvqkkNlTlr2Nd2ScocATSmtMz9+BuTf22rknPnhpewvshgI/Zh
	 DAUSBCybTeBG3wvFLjcmMIjaD9HuzAsjwzeH99S3e2ejLbtSojidY2YM584F6cQoW04za
	 HXMERxs8xSIw9A5wp3xNA/2djnrNQhhIf3TDhLEaMxlHeod+cd5Wi10opEHLOuc/PyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALPcp6PL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F588606A31F;
	Fri,  1 Jan 2027 16:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALPcp6PL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4AE1F000CA;
	Fri,  1 Jan 2027 16:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819255;
	bh=mfm6BLdcFpbhuNVh+pDe3DECagvrLEZXbLgNZMfpVSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ALPcp6PLKyzkqbnwQ5EzIjDeNodF0Qwt9taygzsFvHA+ZZ8Z2TVkoCxCSKrW8uDLa
	 UyBfBvoN4YOBSumMEPRmr5bjmFB+R0hoxxh+HWkTI5DxYSIY05y4fWGzqGqJaen7NV
	 m5rQLm7TYT58QaXLQlPU9vovYHtjVGQklGANJ647yvj6wKFRHriE4q5ZtmUA/+nfM4
	 2oPlafNfVPoNZyrhgScHmu662pcdZmLGAmmmoBNjTfFPkT1qgMoERW+O24ZYxx6zXh
	 P11BCigCqC5fcqa/4yteh3wqgIpaPHoYJmNegp2VkJzEoUFlzS1QBDxH7AfKv716oj
	 968ke+35im31w==
Message-ID: <sashiko-outbox-294839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: qcom: q6apm-dai: don't requeue capture buffers on
 close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Mumtaz" <faisalmumtaz89@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20270101154733.60504-1-faisalmumtaz89@gmail.com>
References: <20270101154733.60504-1-faisalmumtaz89@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 16:00:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: q6apm-dai: unlocked state write and TOCTOU in
  q6apm_dai_close()
--

commit 802b1e3f9fe3a46112b1160338cd7f723daa5c5c
Author: Faisal Mumtaz <faisalmumtaz89@gmail.com>

ASoC: qcom: q6apm-dai: don't requeue capture buffers on close

This patch sets prtd->state to Q6APM_STREAM_STOPPED before calling
q6apm_graph_stop() in q6apm_dai_close() so capture buffers returned during
stop are not queued again.

> diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6ap=
m-dai.c
> index 3d667d7c612e2..999bc1360f13c 100644
> --- a/sound/soc/qcom/qdsp6/q6apm-dai.c
> +++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
> @@ -717,7 +717,11 @@ static int q6apm_dai_close(struct snd_soc_component =
*component,
>  	struct q6apm_dai_rtd *prtd =3D runtime->private_data;
> =20
>  	if (prtd->state) {
> -		/* only stop graph that is started */
> +		/*
> +		 * Only stop graph that is started. The stop returns the capture
> +		 * buffers; mark the stream stopped so they are not queued again.
> +		 */
> +		prtd->state =3D Q6APM_STREAM_STOPPED;
>  		q6apm_graph_stop(prtd->graph);
>  		q6apm_free_fragments(prtd->graph, substream->stream);
>  	}

[Severity: Medium]
Can the unlocked write to prtd->state still race with event_handler() and
queue a capture buffer after the graph stops?

q6apm_dai_prepare(), q6apm_dai_trigger(), and the DATA_WRITE_DONE path in
event_handler() all protect prtd->state with the PCM stream lock.  ALSA cal=
ls
q6apm_dai_close() without that lock, and the DATA_READ_DONE and CMD_EOS_DONE
cases in event_handler() also access prtd->state unlocked.

CPU0                              CPU1 (apr_rxwq)
                                  event_handler() [DATA_READ_DONE]
                                    prtd->state =3D=3D Q6APM_STREAM_RUNNING
q6apm_dai_close()
  prtd->state =3D Q6APM_STREAM_STOPPED
  q6apm_graph_stop()
    gpr_send_pkt(apm->gdev, ...)
                                    q6apm_read(prtd->graph)
                                      gpr_send_port_pkt(...)  <-- late read
  q6apm_free_fragments()
  q6apm_graph_close()

q6apm_graph_stop() sends APM_CMD_GRAPH_STOP over apm->gdev while q6apm_read=
()
uses graph->port under a separate lock, so the stop can overtake the
in-flight requeue.

That leaves an unanswered read request across APM_CMD_GRAPH_CLOSE, which can
still wedge the DSP until reboot.  If q6apm_graph_stop() returns early (for
example on timeout or shared graph start_count), q6apm_free_fragments() can
also clear graph->tx_data.buf before q6apm_read() dereferences it.

Would updating and snapshotting prtd->state under snd_pcm_stream_lock_irq()
in q6apm_dai_close() (unlocking before q6apm_graph_stop()) and guarding the
DATA_READ_DONE and CMD_EOS_DONE cases in event_handler() with
pcm_stream_lock_irqsave close both the data race and this window?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101154733.6050=
4-1-faisalmumtaz89@gmail.com?part=3D1
