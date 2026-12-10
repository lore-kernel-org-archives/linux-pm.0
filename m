Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917619;
	b=3EbJDv/VW1ZT/KYBV80y23/NvWReislcnqtaGQ43P3MnchX02l2zJjmREUzhkLrULkyz
	 7Dxa6mtInU9dtdDN1f4l4y5iiwTGrm8sNOmAmNvYk/mxSSfp7oEFGpQn8pT1nmxPVPMef
	 nV9Nk5QIvOsOKbktTW5ViiflOMxxgRZV3uC/kOpBoKH2i5lMQUQWWaOHCd6Jscx8feHkO
	 tgtDmeb84wMwq8zsSohXpsprxxqGd/Dx3BLrTesSAiEzz3EPJPF4Ttc4DQ84iGit0Itj1
	 4L83h78kXR6ROGRtS6wZivEFrcho2rzE3MhDisfOzy2zwdtHOnGG7Wx/QdJWQv54k3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqB57MXnAcYi9CTkB/Tpl96+Rogsr5zpswRWsIxzfmw=;
	b=xdFRW/CyUZIrYpM/UP0Fit8pk12jASd15R1UUBgbuS2LlDiwSYUMFgT+eCagst44LnxP
	 jYALvHZLkFttxc/sNys5tqDGpbfcw62fho1p4vMo2vfmZQVgPmPagCZxIUfSkpyP33uz0
	 8U0HpacirWZjiAGpYMmPQGIXFBpe7XXxKlemN7TyGljTVHFCiXGC5l2X+kEI4p8f/nb0o
	 XZ/PL83LIunon3dRpj/rIKIB5pQAQB1UNUapBjs9eu4lrf0KcgWn2TvoH/u+kI6Y/qkih
	 N/eY/IX8ZkN5j9HUJ2/3mWcKvOgveJ4JBrFGb6zZTOqsR0nRrQrrNG2OfrnGoK/j32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1+xY81m;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACD3606A681
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACD3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1+xY81m
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f06ff94acfso13833045ad.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917618; x=1797522418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqB57MXnAcYi9CTkB/Tpl96+Rogsr5zpswRWsIxzfmw=;
        b=s1+xY81mjD+3JhU3IpfNnk2U3NNd9hSquoix5k9FhYGi3wkEH5z/eHaKmBiDjMGXap
         TZ+cW/lgBKZMqZhmnaQtzHe4nv9HtHxobnROQor5ajKwbfs9kSeJfio0wo8fl/g6kBXG
         8+xNQvN14sM3fhQt+Xp7B9p6bvBjctGHIHOk2/ywbERwatdPtfeNylEjUS0dVZlS4p2D
         yPVQirZVzP7fc9oEoQcaPrD2iEl7PXOsdZ37te1Lt4q5vE8Kh/yAtyhyG2TO+7yAKX4f
         BtyBP8r+h7/h2FPj5vmaCP02ml1zAZtL85lGGYqMTpystlPPsf8HEakU9x7D4kk/xqza
         oH7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917618; x=1797522418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqB57MXnAcYi9CTkB/Tpl96+Rogsr5zpswRWsIxzfmw=;
        b=TxfSkGCtoDndXUORoDJswEIUFziEEaHBTGQGxON0PQSQZgAzkm3nbRK+7fqs07Ls09
         6Uu4ucMRP4fpwRaiySjDt2yDaTv77142O0gzfkYixxk+SD/0boSfuEcZ9tggURQegkUK
         gHDFb/xRhzF/5crQahvdjSri+pmFHA6/oPPik6eu/mAeqJdVP35g9p2xugIlUILfvEim
         KbmeVC1sZ6DJTUyP/r43n13psWqmbN63ovOgOz3u4DciAtlmvpEYmrjFGl9Hkc3G14bC
         jooPWYdCMUkoOidHbk45ril/8oVhvZTwkv1X00RtSHUQSzfb48NwIiBeaXeC+K0qcBmq
         NejA==
X-Forwarded-Encrypted: i=1; AL+hErFrf6w2cOhJdKWh8vQSZKL7MYsSUUvW7EFhP8V5F89Rvgi1bU+AXyHVOKQSCKeNYIEUnxdvYG735w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4QEbDR58NOcTmekHsXhu0l7JSWtL1bpW95ollnLbD1kwXRYkE
	S5+TQ7J/l1ER+yWQiP0l4+YSbb3bqGo8qA7+yBp+0LPBK1FZZWFIH7WP
X-Gm-Gg: AZFdTZe/IQm43AUfMr2zlivit1DVPFJWdiDUjFJGKSUQtdyj5X21DYiksd1kGfsUVol
	g7u5BiuZ4jqBqlfUwINVTkLqzkP5CUnCuj27kP7WjCaWpExFa2KrX/N7FK6dT0IyWbjx/vSYX77
	A1ik+vuRe5ShBiD51MxUhzos0P/AWgjtcgDiEgpykvjESrdLLYBpkKudAOhhJsn+JOdlYdsgVI6
	jvNA0rcBGIUPof2y0yV8U1MoEflVpn9TFYr8J8y2s1VXhTqzdLE0DaJLf3aFmd87jykJSN1vzlI
	V9m37fKSaJeb1TIEHNzpGJosMphoNpsSleQYUmNTwxFyS7VPEqeZMbNT9LvXNTxp07ySeQhZpIg
	WN2LkJ1mv4cQ1R2dUS9jhLDvynDS6R0rExrVqC/3rdkaS83weFNszrrt4Kj7UvZ3K7DSQzrBLST
	39ZFpg6qN2+BCNPs7YvUiZDz5bzq4PwzcS6eWOAVguad67v9tvW5i/JMOIqchdoBai4eJ7vz+hy
	a/d6zjkdfoLcLfeBtVz/WAWc46U0dCebWCpwHGae4SAdhGH4rHrA+SwcZ9Of2SShggmMRoMXcGx
	jWrWpTP/RIa8EzOX0lnKQKfY8CgTMNFkuezHBZO+v9B6oI2+uoSIakep+h5r2/oBmmRyfRjfu/1
	/vWbJxhapQGzF3LtaSY/0zyawciIxyEOpycDvu/Gw4YQ=
X-Received: by 2002:a17:903:38c4:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f42c545815mr66850745ad.55.1796917617865;
        Thu, 10 Dec 2026 07:46:57 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3319c3sm43770595ad.2.2026.12.10.07.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:46:57 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: Fix runtime PM usage counter leak in port bandwidth debugfs
Date: Thu, 10 Dec 2026 23:46:49 +0800
Message-Id: <20261210154650.50670-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2c776bd6-f637-4095-af4d-18c4c62d36ad@linux.intel.com>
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

On 2026/12/10 21:04, Mathias Nyman wrote:

> On 12/9/26 12:52, Mathias Nyman wrote:
> > On 12/7/26 19:20, Yiwei Lin wrote:
> >> pm_runtime_get_sync() increments the usage counter even when it fails,
> >> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> >> instead, which leaves the counter unchanged on failure.
> >>
> >> Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> > 
> > Added
> > 
> > Thanks
> > Mathias
>
> Turns out I already had an earlier patch for this queued up:
>
> https://lore.kernel.org/linux-usb/20261129-s2p-c11-v1-1-104ac0679b2d@mbzuai.ac.ae/
>
> Thanks
> Mathias
>
>

I am sorry for failing to notice the duplicate fix.

Thanks,
Yiwei Lin
