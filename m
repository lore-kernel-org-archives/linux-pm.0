Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861149;
	b=RTYluSDRDLodo8XM3zxKjl99Ed6rR9V22UzGUmT2QOZSVQVKYMLxxP+i0aX9Y04J6M+6
	 cXKvpidHz+/2v+RFgan4ceRqnBZmq0I0AFKseOInHd5+U+XNZElakXDuHearmwBn3kW44
	 HR3ibuU+WPRCdl/wYRWHKXqWmkjpUY6j+TPxg4V+QnhP4DuyZg957ngkYyj6nvdeyXvBM
	 rppg0kPV5ento1nhIQjbTDjmteUerlEIO3zQIUoCQJqk8gYoG6f0DOYSOzWjBrhfvhd65
	 Gi1NFPDrgRcgsAUl0rd7fmbZJMFb4XFRmYwPbUeb0ceOfHq3yJeBt3a7tk5jsFElC2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
	b=qdfxgBw+HIIRNETiny0JCTwgRT2Ge3hGY5y0XXUlf0cARks3wUeFbiYISWxI617yaVMK
	 bZfVrCE6DiFg1AH50he1+IHg2jzpujuaAY1F3UISbm6mlRIsLJ8Yq+0op+VU79shL5nV+
	 dn4Qgi5fZ7ERCVYVnMsJoJKybtxpD92dgQBNnXbA59eWqN6YRtGkYhhFMA2iYHeMwqpYb
	 xQSpP6cJf0pBRYQCxaHj97ZfgPy0v4e2P0asSWGsmcJDBzgmF4qyGk2pKQ426yv2/iIRm
	 7dP44mneXyist0SJWkWO3axSo57Y87JaNzIM4HMpNZiL6RxhBqWm3virw5rrl4OsIOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33EF606A33F
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33EF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f515db4bso10733137b3.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797861148; cv=none;
        d=google.com; s=arc-20260327;
        b=ZwcIAAFXmY/gr35OzhZMJ/r6/TsWKCBdAKrDVjdq5LkA2/Jjw7geAi196Re+HjdSYZ
         wiYLhAXDSp3wF/ar6ReyxhWjZykfiXwoAqvNAFD6neRZOOvLSgHEMWOgMSBZ4d30jZIf
         nK1v/SHAPOnF2YqKXDu2fEkRSan/XZG4qEpxhGJMVk/vLAmBqCPF4pYHu8PzwQ0833ge
         fDXrhzBSbfdPiFitf7QvlQtj7Ia6sz/pAt+5XU5zobrJtb2iladgomBCJm/NktwsCWWa
         eDDEtMWjDBml6pbLmEXtIz8bV2aLkcM3Tlcjy3exVn8VeM3/yc//MgDbPc4RnG9blH0D
         Fgzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        fh=0Bt6PXLJ/H6MGEolWWvAhoJ0Q1oqIwlePjfLkXN5r3g=;
        b=gpJEbE4BlS7CePlcucL+WebaHnrRmq3ZtntPwjfxf/DXLnAsSeRCA6luT/pG671jC/
         /hwa7KF8PQTXXNq1X2QgAfU2keTMe7acZtVMAYZryDcCWpebyrdIjzlmQLlXP5Y71qRN
         V9T3FZQ1PyKn4+7hzFZoUbDMcq5oFf/o5XAygqHWqstunNlvx8ij0DEjD6kJAuT7hI8p
         dL7iX40fp7BdtqjQJlbkIH0woaUWewb9vX0Xu2sRsBemx6in67srRYRjqLZrVIkE4wG3
         4p8lLKNnA43I2Cfpvuv+UHZNq1aKaDzz712zVHpXKp3Q/4mxda4nX9vPXy8OJECrkkbh
         PP8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861148; x=1798465948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=wrJ0We9qwbtumqFWjiEk9uKnYacvmmoZiexb3Gak7wJEOqGoJuKIZrPgLVGqBlwI26
         mC6TwRY4MyJpbAX0WOs5a/idz81lSo0TT5Ywk52TVaUFjS/1b4ZPqJCuZ9PZoKTGOA7U
         mlMldps1q/B2Z6OqfWuC+ot+tD/SFQgx+DgVMoZ5xaL7n22XvOMPQM7FkMw4ljKGbh5D
         IZdAEAO5eyK1bvthYUc13/5Hn74XbKGM9K7SgJhS6+h+W7ncr/tU9aETN6MOb7Q7d6Yk
         lcdVD6wzYQCQbR0MV1By9KI6Jq9KoEcjiump3MfQmMFjuGcLeHLepWDe0qUr7LgzIryq
         soLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861148; x=1798465948;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=LloMoTCVgn0YwALOnCrQMkaWgoJuLQRS6GnGUM3SP2D1dqEzWfkoSM1acxRSTIFtnq
         P6aOD/iYvzvlqo8BVQzKL100KWA69sQh2gGq4NTZv27SpARrq9UF9EM0h90oToulwzJS
         ACFQHQ5F3IJ8EpKzn6h4nkExA/EJaUPys76Dp2DyKVPMxowZ5WkbMa3yYkMmhsamU6Fl
         b6cNTAEjeawTnpo2omGqRV9Y6LiyCOQ4VnSfoU+zRHTBfiV8Vl/078wsgBVlrULCimBe
         2XexNPl/bw8mnbdN/inr891FkiTzHqgTPdvtrO7Lqz38q/+hpi3v5xrHa0FprGwOvIQC
         rPYw==
X-Forwarded-Encrypted: i=1; AL+hErE7GK8A7xr1qxxf9o2nUJoxiu8xbOA87dnpq1Keo1oyc08OkLquffyYHwXBPtNa5KoXfS/oJwDMLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnwE0sx+Tmnu3Nm0WA1qUkSdAPz83s9/LpYWHy4AQIwFaiI1rG
	QRZ7WrXK0QAJ4rbNxm0y2jUN4a047jfAtkOpUf0toA6FkABZ9ljtN8OFNpFhRT9QRn8r7Rl1GC9
	YkEQ8YZReBxTo6sqtTJuVc0yfoRUfmKQ=
X-Gm-Gg: AZFdTZdEC0jfz0wKL5YsEfq1eaeXXtFrzEuLUnOjWVEmpSdUZ84YsomIIviWajg3j6o
	5s8CmCpbzKJIfJcHWYulnakZpFUlE1xVw48DmDhDOLZARfQE2VitJl1jWYBElbyYwXzyfwYJ9JF
	EsDeS0l3PnMEmKksZRTD357SkY71W7/QDXB1MqEabKBebSIEpNgreC19wIQm0pTEOikftb8WxTc
	/LvZ3aYhfM21Ui49kb/DUQcOBk9n1ICOkyy0gxYV/IIdLlUlGIbC76PIG+HFhm8Gbk0DbyFciBc
	XucDroaXweTeMw4cJVitR1Cu161Y7KS0yrmhiA/9uISMTkm2CBftZHpm0ZiPCsn0NZeFfSiXSBp
	ol8aMcACZbo+CctlX5TWpqUAnycaV9k7s4Sthu/0yDzql1of6lFf9zDh1h95zauPIB9dVr9SRBh
	nnLifTQVJL9MhP2y+5Aay236J47nWcW3byGg7Mltr2L1m1VMIMM9lAnrzNcpmRsTvZEp0GGrw3
X-Received: by 2002:a05:690c:30a:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b90d6f7ce8mr2838557b3.100.1797861147351; Mon, 21 Dec 2026
 05:52:27 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com> <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
In-Reply-To: <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 14:52:16 +0100
X-Gm-Features: Aa3M54oSNtvlnQo683I2HbcbQXHe654dO8a_Sn67ZRFo7FFEWY1cWAGXznYTgII
Message-ID: <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org, 
	viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com, 
	broonie@kernel.org, angelogioacchino.delregno@somainline.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> > >
> > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > >
> > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > domain performance states for CPU frequency scaling.
> > > >
> > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > for SoC-specific OPP selection and array power mux control.
> > > >
> > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > Dybcio.
> > > >
> > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > >
> > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > ---
> > >
> > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > that?
> >
> > Hi, I saw the series, it should be possible to use that as a base
> > instead, but it's going to need to wait until after Christmas.
> > I am worried that it's going to stall again as it's quite a huge patch series.
>
> I need to take a look at your patches too. Maybe it would be easier to
> land yours first.

Julius found a decent number of missing things that he fixed, I
planned to send it as v2, but then your series was sent, so I paused
that.
The tree that includes these latest patches is here if you are interested:
https://github.com/robimarko/linux/tree/qualcommax-next-20261211

It also contains IPQ6018, which was planned to be sent after IPQ8074
CPR laid the foundation.

Regards,
Robert

>
> >
> > Regards,
> > Robert
> > >
> > > https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
> > >
> > > Konrad
>
> --
> With best wishes
> Dmitry
