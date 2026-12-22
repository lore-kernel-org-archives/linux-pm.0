Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944098;
	b=NiEwmFwX3yNcm3dK3QiuT4Vcb0V90CpVHAzo3IHTsrwsfBUbcjx9LPBxEtb83pOdepBR
	 hiqMv7LuJcX87fA6L0mZNvac+kAWXpZTcHc5j8+QR9CJljdVfMbBWaWxJBG7ERgENMvdU
	 lKzh2P8igYdVoNuZcju0trl4jmnTFHtdNzBFQoXjlOJ+s7NyxARQuBJ+QCZlTdpaZhRMa
	 irp0IvtsCLl3XJCZBkp9QPIHNrhVHsGY7BJ9r0k6pit4xdAeTtDtN21LDklyPDDPRLO7V
	 ewhpzJLs4F+iQLnEAouu/lI7WhlHy6qsQyqi6S7WMwT2XSsJHsVGjxPaAcxoxn79KoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
	b=swXrqf4YRK0FzCjBqjI+7NuX0A/rdfwJOrVgi3FDcuox9yxKrH9mm9gV+S32Cgg/jRz7
	 vQW1Y2az/evhaxP+YtZ22ajMm1NK6vDoDImWKNdk0k+dXPsmPVCP8ZktVeRR3aeX2Tvmd
	 ncjzdLOkAuhvMcfgqZYneURSXKjbsubvJjNPd4c1jKfQ075+UCEtR2qkDbtNXYjS1fPhx
	 cpU4HqUgZWNSZJUjO7zQwoZLlgIpw71+btWtXJpnoW/73bSNHU/pF1eoWyMi1MF70eNES
	 Om/PS94w2YiSy9ZQWxKqK5xx95G6+F86LPJ5sH9Q8Oqm/W9Va28TiFWZGYNeBg9/QdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="as/10FvB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BEB606A333
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BEB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=as/10FvB
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b90fc39805so7323437b3.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:54:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797944097; cv=none;
        d=google.com; s=arc-20260327;
        b=FXTr/Wtj+9WFt+5VV+SvyL2KOR2pZ6kHP1rXvr40tOzNRXw0xkTBQYy8yKuQ73apsL
         QD8FbkwR80Zo/HrFp00najM6EXPYfXzGswRrVGBZQzzvuEGfB8Es+SLoMLDVQ0d9jSOW
         EoD7JpB2RHFL0isByxnAE5+yLw0y+C667sy8730u/p3R6dXG3RF3Qe1qAqZukEEnrqbT
         d44cwiZL0BoASxIGu0SWaXrSegPYAA7EE07x4PiS0l3QXb2Bm5gMkbRIVNTCNsvRJom9
         ZabY0sfAGFu1M1kk85lLNoJp8xI5nR4ls83QkT1iX6BTF0XzP5a7jzLNsX8nN032HQ3h
         FbYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        fh=AT/5GaK1Q+QrQYl6ryzuyMsP8BH5QugikPVLmTcGy3w=;
        b=LtmsuUnzJwkt7NsHKii2PRrgS/ROU8HaDwS9uBWCkDo3MPPQ7pnwBTgIx8GvG7iyvJ
         kflsQ18eJdS2fAAjNl8jSjswFbG0wSWCrtR2g/KMZRIkTVp9cLihRYgwoyK7p+6hQL3/
         nJ2ZnqHGT3RlfZtWqt+dmEDgTL5cFsEdHXcE+TE4zsmplDfm7YfjR3vBjJ7Tgk46fWPs
         ZEBU4VKV3WPhr/YKHEu+9qG16RalmUoCBfgtqSvkflH4joub2jvhXOJIvH0/Im0DgtuU
         Z7jhHDgDzFSQescRTXdH2/AQyr28LepyZnfLeweuU7xA1Nd9U00JjKw1VjpBO3ZAXwKn
         o0fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944097; x=1798548897; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=as/10FvB1IfE8ElS59bEVaXJvTbNTf1S9lvSARQV66kNYVaobLfd7Sh5qQoO6MR11P
         V2EEktMFJaisVjNBBPhlGdoJQnq7VZGitDvd44/y4N4jGcvLAREKi7fT9fM/Y3XHBE/b
         pTH1ioKAho/st+PJtVRKcNUzmvUhJRzJC7XlZmzrXkOmtwm6aSJOifVPYH6eP4YSyUjA
         MFc72F73VwKOanuZrqEktHoGSHZwZgGIdID8UzttRDM66uhUmhzPL79RZ0q4R7SCZWpv
         9EvnMvcF3dt3fuD7/08d84ipP9ihFB+27XuN6ECvFI7LQLH2altL7icOPJ1wTvYDu+UA
         yC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944097; x=1798548897;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=2uWYaQ/jk1uQSkeGt/pZHRc8EhyQXp54935MzfwQ45D9DdMqLIFjQHaey7uELfBre1
         Xi6CGAxr3duCMTfXKveeNbge/RXICcbXXRS9FCV68UjB1U1t3zoeZGxhdKpMhY5+ftWo
         CqKtbDaiGfx81Z89sYyhOTUK74EvRc0u7pYooXcWUxI80zoxm7lONAwEWvAHrSFffThp
         Nsvxan2uh2AF8o1EIvRqhayfwuEpBS30NfA9wcuTjKGI1JpmTJVKAJt+6x0Tjruxg4D7
         SE36XqVy1C4KKZnk1No6/82IFntyr0F5VVNYntWRFtF004z2h2AV2vQvRKs15xVHG5XE
         v+FQ==
X-Forwarded-Encrypted: i=1; AL+hErHCqTV7zGDOU0jQMr8e9874z/+w76qmKLof9Toh19W1ESAB0lCW2RJO/+T4z6Hn1eE5X6x9dQ8cig==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgYX4ZVMyBm2mozVIVa7uijCNQyhaT43565PGD5V+zNyjKy7LP
	1cbkoETwIQraXSsDB+BQJpb+5MbsLmfBLBHW1+Ci8SZDUKqZKqf0j3a14i4bqd0XLmI1hvRIEhV
	FPyO75VE31KMtt3BJZ6+whFllSk6TFZI=
X-Gm-Gg: AZFdTZcGHv52gEtpgbLxRA/I9zN8cOBLNQd/VzmlF5lMc8R67DtFu6hWjLIelz2kENI
	DbnWpBTGQ8i1XkL0jj+MNxFZMeGLN0xaWUI2fEKdI9ZT3yClKEoBuyHf87esCXsTMa7PSqbJFiZ
	s2SmVnT23NgymYLNlO2Dy9Ujalnnn4dceozQZaf7ljRhJLfCAYYINQkVH+dfOk2cxK31X1TjFIV
	9EEAizta5Pl2+bBgIXBRgbMsqNqFDr8L0vcGonMhlCy2Mj6Cl5TKoknyy3M7SAP8uowIQsA5tk2
	DXNDLR0Lj3zLG3wGZMJ2vAlb9zuPorYcooiIAFFyd7noNVNJYXJBnmLfZmknTbxyhoyqU0DrtV8
	smVOVgA7zwwyPzRsuZ/L6c7HHJsixUK7oKF0EEPLFYxr0XkdcVUen6XSA8xK60b2LSZrev7n50V
	kyr6bvaXiOpR/4qDdXgOhgCRTCruB26Vm8RZdIeb4RnrSJVKV4U6Rcn2S4NJusJSsXP5h2ioQE
X-Received: by 2002:a05:690c:a211:20b0:8b8:ff13:ff with SMTP id
 00721157ae682-8b91938381emr4160307b3.44.1797944097243; Tue, 22 Dec 2026
 04:54:57 -0800 (PST)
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
 <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com> <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
In-Reply-To: <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
From: Robert Marko <robimarko@gmail.com>
Date: Tue, 22 Dec 2026 13:54:46 +0100
X-Gm-Features: Aa3M54o6L7Tg_WnHDoNclSKv0qXCKsIm3TgMcyEV1fzAxDsrtys2dnOjbjp5_04
Message-ID: <CAOX2RU4YwPFqGmCW+Hh3AS2V71L=PkeWMdmFQZb+LrGqe=JKVA@mail.gmail.com>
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

On Mon, 21 Dec 2026 at 15:39, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 02:52:16PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
> > <dmitry.baryshkov@oss.qualcomm.com> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > > > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > > > <konrad.dybcio@oss.qualcomm.com> wrote:
> > > > >
> > > > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > >
> > > > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > > > domain performance states for CPU frequency scaling.
> > > > > >
> > > > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > > > for SoC-specific OPP selection and array power mux control.
> > > > > >
> > > > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > > > Dybcio.
> > > > > >
> > > > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > > > >
> > > > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > > > ---
> > > > >
> > > > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > > > that?
> > > >
> > > > Hi, I saw the series, it should be possible to use that as a base
> > > > instead, but it's going to need to wait until after Christmas.
> > > > I am worried that it's going to stall again as it's quite a huge patch series.
> > >
> > > I need to take a look at your patches too. Maybe it would be easier to
> > > land yours first.
> >
> > Julius found a decent number of missing things that he fixed, I
> > planned to send it as v2, but then your series was sent, so I paused
> > that.
> > The tree that includes these latest patches is here if you are interested:
> > https://github.com/robimarko/linux/tree/qualcommax-next-20261211
> >
> > It also contains IPQ6018, which was planned to be sent after IPQ8074
> > CPR laid the foundation.
>
> I'd say, please at least proceed with v2 (at least). Mention cpr34h in
> the cover letter and let maintainers decide whether they prefer pulling
> a smaller series or a 70-patch beast (making it to work on several
> generations of the hardware and also for both GPU and CPU has its own
> price). I have a few comments regarding your patches (posting after this
> email).

Ok, I will prepare the v2 with the fixes for your comments and we will
see what happens.

Regards,
Robert
>
> --
> With best wishes
> Dmitry
