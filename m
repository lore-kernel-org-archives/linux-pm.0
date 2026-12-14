Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256989;
	b=hBCSl9w6MP0CJOfgjTnCBj7TfE7F740ZNVXVpBBwMoMPKxHWUg2HzpsBfVhHSkKzKH1t
	 mm9wJIV0onfOMyjm5e3K2ZB3/VFfHPfqluokH5JiJl6KUcjp5DB+tFZT9WAABT39t75YY
	 QTN/0+8W1/MfEGLZ27/KkLkbYZvOszNF9/XSDZJCVI7wHFF45p5gd7oXqWE06eje3b8Cl
	 fmSxKXxFYcEygUPusHaUgAoAYL7AyMPC/p8GmPWgQWB+vRAu25ir7kQjuFFb+bhSER9tv
	 zoC41IlXuiAM+tSaWhl6LKHMht2YqswyVlnpp5IhS4A3p/rz0X4p3REMG9nowUL8+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256989;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-Mailer:
	 X-Mutt-Fcc;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=vE9PT103UJBmvcng/pPMTtpfo5tnwYGqs0hew5fhoFv0DphJSvtAaR62fsFWEVkfmIBR
	 W2BzY6GCKHJ0Sxdb4KILbvs50MmaKjk8XTEca28iRjAwwqq6DpRglebbXI8bUkeLzqDtL
	 ozHWfwp7b3or6+b0ZAOtN2FIk9g9bst4gFLs7P47yOE6LvSzEOOl00uAsphlUPLD0jEtD
	 lpNUhOgdoRWyfsJHO2bGxuOn8z9xZGDgEzFE3IRqHBh4OS6MWigXNLdNANO1w0fG80US/
	 NGnR+eYeMVDJJLIE32Atbs+be9yMaEkZKng/0zY7NiQfVh5M62BJfsYm/3Iqi86U55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I4vnmpl9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pvVYbDQp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA802606A33E
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA802606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I4vnmpl9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pvVYbDQp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256987;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=I4vnmpl92f6nheuvfyQKQAytLX3Ts7Aut9Pj2Z5UQvIsSdiu4rb2pRoUP1sqMsZaUdOqqD
	3q19oiJrbHfgeMzykZAfRfmBQxG3G57pYuFUyRYvymMNXHFsYQBvAxcmQBhA+zync0g6bV
	cQxtdE0nPkz3PwQI4hKvk5KSMOEMhY8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-UBYK-TdFMiGPF4sI-gxAEQ-1; Mon, 14 Dec 2026 14:03:05 +0000
X-MC-Unique: UBYK-TdFMiGPF4sI-gxAEQ-1
X-Mimecast-MFC-AGG-ID: UBYK-TdFMiGPF4sI-gxAEQ_1797256983
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso19904605e9.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256983; x=1797861783; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
        b=pvVYbDQpnn/F4gIih1PwoaJTL5ZjcWLSSUuJliTnR4ngtI/tzgeOr4aDie39IuiQ0e
         95wI3RX19VzxKnStd8uRPajCOT4VJh2PrxMJeljCKgycyMVZO4OfTrhzfhRB9rPDWy0c
         8UeZZ6+9NBijKwH8TlELyJB10qHMzTxlJUmTuWbuThkGVlEU9EKhvHvFieRzT65mQJH4
         q/2nADBhzap45fUDNUke/An9Z+wchlvtWq/fwWHguzp7/L3FXSJMq5bKBCx3q1UYNNrx
         K8hK1B40nZ0hQ2ckcJpiXtWRVyaXrKYUrfV6MeOzo4tofH5JZrh/aKN3PT2wH00KEYqV
         6BHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256983; x=1797861783;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
        b=HmAADsjwBsgPCQNN4yIbjSUcMHP+FXCiEguaQPyHVKqKLcD+Cf9NA0EKxaj0Nzgyeb
         R6yh1+eKrlV18T92FX8wonkboqPFugT1BiZcc+K5r3oOpurA+XeN8GUPp2qrWLZ5kqHP
         HeyFRqJR3mP81wTmH+PCXtsTveNB1U4V0FeYV0Q1I4mgOJpO94uGglwjPQhqBSfNLDkQ
         eCDS4XvyJqdak7HM7y74KC6+auCmxyY9+SwGU2QXxv6YvnSkOu+4Rn9HmfXH/ifVk/h7
         Dmo9sMQ6qzBzF8kZjvAfAaHF3XurMCtsLZf8FAFxsQ1pj3RuZZzp4YoXcjB7HtL6fcYv
         9mCQ==
X-Forwarded-Encrypted: i=1; AL+hErE8SvRzW/J1HS0GeRikfp/quiQvcHJDdtwpbtKO7AynBevOQzn7rOnAEYakiCuYEE/zJHpm7iQllg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YI2GsyfIU68llAhX54eRLsz7wLdlxBTMToi2bwAU47uVPCFAV
	EFi0+2wohh9GXqpbRLDPaaggGpAfF456L0iXuzeh25ceCzUdaHH7u73xF3WxeG39PSEhukaIpTm
	LaBJ0B3yxlxReNTSICFUSOWyS9D68Y0tzdbweNNVuzpjY0sbOEV1cLfMVIRqX
X-Gm-Gg: AZFdTZfVrIWCJfPkiU/k8khRdih5tQBvSII/YkTlgl2VfKcPFVIkwsbx4a+wgq5GOhV
	sHmNX+iJo8l/J3DM6/FOfkE4LFTRz2mz4vno2B70Ts/xfbs/tqy98HYGkHwL6bcWzD5igbytncf
	brJKimbABiS7+RFMOXa8pmspJjAW9A0wcvbKETMZE2uC311j2xHFsVYs9cUUBsZZ4uxKY96Lta6
	BVFJltHtpzoxtNeaLOx2F1AOAaL6sXpItI8rqgu8MSolWQQ71CsYCSCBVlBaJZpnixDPib5E1MI
	Zv6gB0myKqqN2yTflXWNFth4I0NEGhaMXKb0+ihW8UOCNaOmA+IaBB6lM5SMfM/lip2TLZNZiBz
	aiLsyPgVOqATmrKXDNnjfSmDZfA+cZPM8Y6VWRIzThQ==
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46491745e9.11.1797256982526;
        Mon, 14 Dec 2026 06:03:02 -0800 (PST)
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46490875e9.11.1797256981893;
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm259628925e9.5.2026.12.14.06.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v12 05/11] hibernation: clear zeroed free pages before saving
 the image
Message-ID: <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

The restore kernel can use free page frames as scratch memory. Their
contents are not saved in the hibernation image, but their struct page
entries are. Preserving PG_zeroed would therefore make the restored
allocator think the modified pages are zero.

Clear PG_zeroed alongside PG_reported in mark_free_pages().

Assisted-by: LLM
Fixes: 9be4649ee477a ("mm: add PG_zeroed page flag and buddy merge tracking")
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 kernel/power/snapshot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 2b32d882da5c4..15e308cd3e9af 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1278,6 +1278,7 @@ static void mark_free_pages(struct zone *zone)
 			 * Free page contents are not preserved across hibernation.
 			 */
 			ClearPageReported(page);
+			ClearPageZeroed(page);
 
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
-- 
MST

