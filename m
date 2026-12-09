Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825712;
	b=WNofNAPB7frrW1a75CeMKh1hCbAUDcNjI8uZFKpzf45pr2GvGqXQcxI8C2z4n/gcjoiQ
	 FlI40MFvtkKDC2qRJU6iw2iuJqAvFlhB8l5UYhRdk7oGEc8+srJugytx2ArlIJzTI206J
	 dBBu2fhXkhCLrEabIRobj4a2s0ulB2iaKqIuIPtlDQqOoThcDES6syvn684kbjzGKqSyv
	 QxTW6Ydf9Y2jWqN+WXTFImJ842+0gok/8gOmZdj8OfQiqnsKUtiT09w1YT2LG80WM2PKJ
	 J+afREWWVfmhW8QLQnMM2kTRjApaDCSsypXnmGE9KMy3WflsZtyDQqNukW2kft0g28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
	b=GrMRghQ+NYFJUv6UJ8i16eIEIBJnbVQRCBMUSHBZB6My/jCDmsq5O5XcbABPlq2tLXte
	 UT13SmQWeDJDi05c9g93Oj8kLXAPClzPgryxSitSg9VfA+SvVmRfjHxkbRKcQ/yHxWlsi
	 pfJoQtRnHRaamRJYYphiktxblKNBKy6Atuv8/AofU6ayAvmKsky1i/2WWYHABImjQwYBr
	 BRor73wuCq9rJL7Q4nyWIC/fIwcJBre6XZ8iG/jCFCMma41pKw1iZj16GY+W9w1uGxJOB
	 GJ9XSN3e6u0+Hue63YhtOLdy4hamTiLfaY//hvZWz510D2eQS4wjEDAALz0aflqoLVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoDaj05d;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960D4606A682
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 14:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960D4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoDaj05d
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso560884b3a.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 06:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825711; x=1797430511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
        b=PoDaj05d83HtoF5oJXLybY05A6zvLkVGXYL1PF4VbS8kiDkamKMKTTpeys82A/CMoV
         nZU2not/SAZ/E8dJ+2pr2wDfgKQD93YRfjezlj/8WWLHplxm20A4lk/vtqesbTQeNEi/
         QE+51i+WvdJuRlzYM9U3uLHK8BSNEdvHpfasygfz/qOqLv0NzT3N7re3IFVgZ5sqzrrj
         AP9loW6X6cUqaGIwYGyfJW3k7lgd938tcbB+bIM1vHQ/JWAAHf6YfeerKYAMVv7l1ZaW
         rL7efhIS5tV552PcGh/f2IDikhN0aSBULI16cef1OVr/A2JXAcSkt1XIuD6aphq+JHOB
         KNmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825711; x=1797430511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YjseDbzEGWZuFGnhrEXL305gK3yscjt6vbMNdsWvOI=;
        b=1XkNdffaCB24ytK3sDv8qXYiIgcJtcqLPzHwBja4hbOHlTni7tNlPvQ9P2kldndRlO
         hZiNSiCXInVWdSuqAcn++RiV7pGe/zVfdyp80Hkg11kfkQfVGBWRkX3LjjsW3gFyh6Ao
         Bh/wDQpq/ZH7BXheWGb+9Vvzbt0yMlicK1H0cYy3fgno+v6AbCCLH6PeA0WMdm/YJLJh
         j6yv508o+fIUl9VdY1Zh/1Kx1HCAJxwp1usFwwcGJpb8mwEJvQ8QpWj6JOVFObRhmcqR
         f7gRdJSg5bO1mtysdFkZ7l1ZECAFAPAyY2o8WOAqnENDAJ++EbDQKi/iHJyLTlK1O0UN
         cbZg==
X-Forwarded-Encrypted: i=1; AL+hErGry9ly8GUHR2kDKW7MaRNHP400t6PcsTdT5rk9uHG6WiaIbqNjX/QcSeAX2KJ6LAaUiY0GewSpcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFG3S6sQm1Y5nAYN1jclEqjl5RiBX+mjVKBZdpi1u328nsmsnEZ
	V5Qmqh/yQdBmnVF2MgxnHk4RgDxjtnUdlMhtMB8Gv+t++7F+kdpMih/a
X-Gm-Gg: AZFdTZfDD18Smcwnlfb4g3P1kYnnGlWLl2gOx29QlUcnmXg8phWwTN7u0lKjra9ohub
	52CBtJmydPXlqB0onciQ3U1CDBZrbJm2ZyMmX6ynlRPrQ02jwZGS+na16CmbMftfAOvDS/0atY/
	D3Kdi592kcaAkp9JmPmBtT9iqK7hOu/D39hssc3KGB1MTSp6/YcUHo5prCKQ7k4HgZZ5v0lEbBX
	oGIu9Dz7X9P4D1vT2l3JA6u6IxhaL2PY0GXRkb7G+3fIEyHqPGYWLBqTpRwjkCvjv+zlTMKOgoj
	eKRDHepVfJ9Gtnpl5xF4Dy3bRgtnSUg8OSMqsO7ONcZDuFCUrLNpV6OR6o4gyp+28VlZxkPN41J
	PnxG9G6nImj26zRP5C7hJroUjlgv6BnFtEKAsbyCABsDOFr5RDel7y/kRnL60q8UCWH43UypUo+
	od+Z4a/GU/UaQiRaO1xt99tSdOcP5r+tPE7AbyBThwU66ZUlUifDnh1o/7/4zqgzlGomcZWKOe4
	M6ugiKCJROxKvwU3qmaijh39zcR6unYNIPgBkC9AsHhrKZv9nUpp7TdNhWaleeW9TF9cUhoODn7
	MkMGaD95lV34xkkA9bNLaBZbTmOIXwokI24JQdluQ/Mi+nl2ICAyGq2GXk40Z5kPYF+MBO4Tgit
	qRJ28nNJ8pTaoguH5mTEMehlXadaHSdTAXqAcSa24CcI=
X-Received: by 2002:a17:90b:4c0d:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b86f596c33mr3046269a91.13.1796825710805;
        Wed, 09 Dec 2026 06:15:10 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc864949sm1799680b3a.50.2026.12.09.06.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:15:10 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Wed,  9 Dec 2026 22:15:02 +0800
Message-Id: <20261209141502.31465-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axcKiLF-Cu8Sm3Aj@SMW015318>
References: 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026/12/08 03:35, Frank Li wrote:

> On Tue, Dec 08, 2026 at 01:48:05AM +0800, Yiwei Lin wrote:
> > On 2026/12/08 01:30, Frank Li wrote:
> >
> > > On Tue, Dec 08, 2026 at 01:20:03AM +0800, Yiwei Lin wrote:
> > >
> > > Subject:  replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
> > >
> > > >
> > > > pm_runtime_get_sync() increments the usage counter even when it fails,
> > > > and the error path here does not drop it. Use pm_runtime_resume_and_get()
> > > > instead, which leaves the counter unchanged on failure.
> > > >
> > > > Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > > > ---
> > >
> > > APIs pm_runtime_get_sync() should be removed after convert all. Can you
> > > grep all for each subsystem to fix all instead fix one by one?
> > >
> >
> > Hi Frank, for now, I have only addressed where `pm_runtime_get_sync()` was used
> > without proper error handling(leaking the reference).
> >
> > While replacing all calls to `pm_runtime_get_sync()` with
> > `pm_runtime_resume_and_get()` is a viable option, it would result in a many
> > commits. Would you recommend applying these fixes on a subsystem-by-subsystem
> > basis?
>
> One patch for one subsystem. at lease for one pattern.
>
> like this patch change.
>
> Some driver use
>
> if (pm_runtime_get_sync())
> 	pm_runtime_put_noidle();
>
> Use another patch to simple codes with pm_runtime_resume_and_get().
>
> you may find other pattern, just group it and fix all.
>
> Frank
>

This patch is now patch 1 of the spi series, please ignore this one:
https://lore.kernel.org/all/20261209134249.28957-1-s921975628@gmail.com/

I didn't convert all pm_runtime_get_sync() callers. Some ignore the
return value and put unconditionally later, so pm_runtime_get_sync() is
what keeps the usage counter balanced there. I only converted the ones
I think are worth changing.

> > If you prefer this approach, I can follow up with the corresponding changes.
> >
> > > Frank
> > >
> > > > Found with a Coccinelle script that checks runtime PM get/put balance on
> > > > error paths. The patch was prepared with the help of an AI coding
> > > > assistant (Claude).
> > > >
> > > >  drivers/spi/spi-nxp-fspi.c | 2 +-
> > > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > >
> > > > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > > > index 66cb58f95fdb1..814b4feefc8e6 100644
> > > > --- a/drivers/spi/spi-nxp-fspi.c
> > > > +++ b/drivers/spi/spi-nxp-fspi.c
> > > > @@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
> > > >
> > > >         guard(mutex)(&f->lock);
> > > >
> > > > -       err = pm_runtime_get_sync(f->dev);
> > > > +       err = pm_runtime_resume_and_get(f->dev);
> > > >         if (err < 0) {
> > > >                 dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
> > > >                 return err;
> > > > --
> > > > 2.34.1
> > > >
> > > >
